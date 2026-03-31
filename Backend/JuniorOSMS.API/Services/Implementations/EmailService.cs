using MailKit.Net.Smtp;
using MimeKit;
using JuniorOSMS.API.Services.Interfaces;

namespace JuniorOSMS.API.Services.Implementations
{
    public class EmailService : IEmailService
    {
        private readonly IConfiguration _config;

        public EmailService(IConfiguration config)
        {
            _config = config;
        }

        public async Task SendOtpEmailAsync(string toEmail, string recipientName, string otp)
        {
            try
            {
                var emailSettings = _config.GetSection("EmailSettings");

                var message = new MimeMessage();
                message.From.Add(new MailboxAddress(
                    emailSettings["SenderName"],
                    emailSettings["SenderEmail"]));

                message.To.Add(new MailboxAddress(recipientName, toEmail));
                message.Subject = "Your OTP for Junior OSMS";

                var body = $@"
                <h2>Your OTP for Junior OSMS</h2>
                <p>Hello {recipientName},</p>
                <p>Your OTP is:</p>
                <div style='font-size:24px;font-weight:bold;border:1px solid #ccc;padding:10px;width:120px;text-align:center;'>
                    {otp}
                </div>
                <p>This OTP expires in 5 minutes.</p>
                <p>If you did not request this, ignore this email.</p>";

                message.Body = new TextPart("html") { Text = body };

                using var client = new SmtpClient();
                await client.ConnectAsync(emailSettings["SmtpHost"], int.Parse(emailSettings["SmtpPort"]), false);
                await client.AuthenticateAsync(emailSettings["SenderEmail"], emailSettings["AppPassword"]);
                await client.SendAsync(message);
                await client.DisconnectAsync(true);
            }
            catch (Exception ex)
            {
                throw new Exception("Error sending email", ex);
            }
        }
    }
}

/*
📌 HOW TO SETUP GMAIL APP PASSWORD:

1. Go to Google Account → https://myaccount.google.com
2. Click "Security"
3. Enable "2-Step Verification"
4. Search "App Passwords"
5. Select:
   - App: Mail
   - Device: Windows Computer (or Other)
6. Click Generate
7. Copy the 16-digit password
8. Paste into appsettings.json → EmailSettings:AppPassword

⚠️ DO NOT use your Gmail login password
*/