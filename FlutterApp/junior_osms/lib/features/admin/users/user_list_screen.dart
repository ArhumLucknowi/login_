import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../providers/admin_provider.dart';
import '../../../core/theme/app_colors.dart';

class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  bool isSearch = false;
  String searchQuery = "";

  String selectedClass = "All Classes";

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 3, vsync: this);

    final provider = context.read<AdminProvider>();
    provider.loadUsers();

    _tabController.addListener(() {
      if (_tabController.index == 2 &&
          provider.studentList.isEmpty) {
        provider.loadStudents();
      }
    });
  }

  List<dynamic> searchFilter(List<dynamic> list) {
    if (searchQuery.isEmpty) return list;

    return list.where((e) {
      final name = (e['fullName'] ?? "").toString().toLowerCase();
      final id = (e['userId'] ?? "").toString().toLowerCase();
      final email = (e['email'] ?? "").toString().toLowerCase();

      return name.contains(searchQuery.toLowerCase()) ||
          id.contains(searchQuery.toLowerCase()) ||
          email.contains(searchQuery.toLowerCase());
    }).toList();
  }

  Widget shimmerCard() {
    return Container(
      height: 80,
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  Widget avatar(String name) {
    final initials = name.isNotEmpty
        ? name.split(" ").map((e) => e[0]).take(2).join()
        : "?";

    return CircleAvatar(
      backgroundColor: AppColors.primary,
      child: Text(initials,
          style: const TextStyle(color: Colors.white)),
    );
  }

  Widget emptyState(String text) {
    return Center(
      child: Text(text,
          style: GoogleFonts.poppins(fontSize: 14)),
    );
  }

  void showDetails(String type, dynamic data) {
    showModalBottomSheet(
      context: context,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("$type Details",
                style: GoogleFonts.poppins(
                    fontSize: 18, fontWeight: FontWeight.bold)),

            const SizedBox(height: 10),

            Text("Name: ${data['fullName']}"),
            Text("ID: ${data['userId']}"),
            Text("Phone: ${data['phone'] ?? ""}"),
            if (data['email'] != null)
              Text("Email: ${data['email']}"),

            if (type == "Teacher") ...[
              Text("Class: ${data['className']} - ${data['section']}"),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("Deactivate"),
              )
            ]
          ],
        ),
      ),
    );
  }

  Widget teacherTab(AdminProvider provider) {
    var teachers = provider.userList
        .where((e) => e['userType'] == "Teacher")
        .toList();

    if (selectedClass != "All Classes") {
      teachers = teachers
          .where((e) => e['className'] == selectedClass)
          .toList();
    }

    teachers = searchFilter(teachers);

    return Column(
      children: [
        DropdownButton(
          value: selectedClass,
          items: ["All Classes","Nursery","LKG","UKG","Playgroup"]
              .map((e)=>DropdownMenuItem(value:e,child:Text(e)))
              .toList(),
          onChanged: (v)=>setState(()=>selectedClass=v!),
        ),

        Expanded(
          child: provider.isLoading
              ? ListView(
                  children:
                      List.generate(6, (_) => shimmerCard()),
                )
              : teachers.isEmpty
                  ? emptyState("No teachers found")
                  : RefreshIndicator(
                      onRefresh: provider.loadUsers,
                      child: ListView.builder(
                        itemCount: teachers.length,
                        itemBuilder: (_, i) {
                          final t = teachers[i];
                          return ListTile(
                            leading: avatar(t['fullName']),
                            title: Text(t['fullName']),
                            subtitle: Text(
                                "${t['className']} - ${t['section']}"),
                            trailing: Icon(Icons.circle,
                                size: 10,
                                color: t['isActive']
                                    ? Colors.green
                                    : Colors.red),
                            onTap: () =>
                                showDetails("Teacher", t),
                          );
                        },
                      ),
                    ),
        )
      ],
    );
  }

  Widget parentTab(AdminProvider provider) {
    var parents = provider.userList
        .where((e) => e['userType'] == "Parent")
        .toList();

    parents = searchFilter(parents);

    return provider.isLoading
        ? ListView(children: List.generate(6, (_) => shimmerCard()))
        : parents.isEmpty
            ? emptyState("No parents found")
            : RefreshIndicator(
                onRefresh: provider.loadUsers,
                child: ListView.builder(
                  itemCount: parents.length,
                  itemBuilder: (_, i) {
                    final p = parents[i];
                    return ListTile(
                      leading: avatar(p['fullName']),
                      title: Text(p['fullName']),
                      subtitle: Text("ID: ${p['userId']}"),
                      onTap: () => showDetails("Parent", p),
                    );
                  },
                ),
              );
  }

  Widget studentTab(AdminProvider provider) {
    var students = searchFilter(provider.studentList);

    return provider.isLoading
        ? ListView(children: List.generate(6, (_) => shimmerCard()))
        : students.isEmpty
            ? emptyState("No students found")
            : RefreshIndicator(
                onRefresh: provider.loadStudents,
                child: ListView.builder(
                  itemCount: students.length,
                  itemBuilder: (_, i) {
                    final s = students[i];
                    return ListTile(
                      leading: avatar(s['fullName']),
                      title: Text(s['fullName']),
                      subtitle: Text(
                          "${s['className']} - ${s['section']}"),
                      onTap: () =>
                          showDetails("Student", s),
                    );
                  },
                ),
              );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AdminProvider>();

    return Scaffold(
      appBar: AppBar(
        title: isSearch
            ? TextField(
                autofocus: true,
                decoration:
                    const InputDecoration(hintText: "Search"),
                onChanged: (v) =>
                    setState(() => searchQuery = v),
              )
            : const Text("User Directory"),
        actions: [
          IconButton(
            icon: Icon(isSearch ? Icons.close : Icons.search),
            onPressed: () =>
                setState(() => isSearch = !isSearch),
          )
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: "Teachers"),
            Tab(text: "Parents"),
            Tab(text: "Students"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          teacherTab(provider),
          parentTab(provider),
          studentTab(provider),
        ],
      ),
    );
  }
}