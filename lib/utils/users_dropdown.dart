import 'package:flutter/material.dart';

import '../model/patient.dart';
import '../model/task.dart';
import '../model/user.dart';
import '../model/users.dart';
import 'api_service.dart';

class UsersDropdown extends StatefulWidget {
  final TextEditingController usersController;
  final User user;
  final Task? task;

  /// Callback to send selected priorities to parent
  final Function(List<Users> users)? onUsersSelected;

  const UsersDropdown({
    super.key,
    required this.usersController,
    required this.user,
    this.task,
    this.onUsersSelected,
  });

  @override
  State<UsersDropdown> createState() => _UsersDropdownState();
}

class _UsersDropdownState extends State<UsersDropdown> {
  List<Users> users = [];
  List<Users> selectedUsers = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadUsers();
  }

  Future<void> loadUsers() async {

    print("names ${widget.task?.assignedToFull}");

    try {
      users = await ApiService().getUsers(widget.user.id, "");

      if(widget.task!.assignedToFull.isNotEmpty){
        final csvNames = widget.task?.assignedToFull
            .split(', ')
            .map((e) => e.trim().toLowerCase())
            .toSet();

        final matchingUsers = users.where((u) =>
            csvNames!.contains(u.name.trim().toLowerCase()));

        selectedUsers.addAll(matchingUsers);

        if(selectedUsers.isNotEmpty){
          widget.usersController.text =
              selectedUsers.map((e) => e.name).join(', ');

          widget.onUsersSelected
              ?.call(selectedUsers);
        }
      }


    } catch (e) {
      debugPrint('Error loading users: $e');
    }

    setState(() {
      isLoading = false;
    });
  }

  void _openMultiSelectDialog() async {
    await showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text("Select Users"),
              content: SizedBox(
                width: double.maxFinite,
                child: ListView(
                  shrinkWrap: true,
                  children: users.map((priority) {
                    final isSelected = selectedUsers
                        .any((p) => p.id == priority.id);

                    return CheckboxListTile(
                      value: isSelected,
                      title: Text(priority.name),
                      onChanged: (bool? checked) {
                        setDialogState(() {
                          if (checked == true) {
                            selectedUsers.add(priority);
                          } else {
                            selectedUsers
                                .removeWhere((p) => p.id == priority.id);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Cancel"),
                ),
                ElevatedButton(
                  onPressed: () {
                    widget.usersController.text =
                        selectedUsers.map((e) => e.name).join(', ');

                    widget.onUsersSelected
                        ?.call(selectedUsers);

                    Navigator.pop(context);
                  },
                  child: const Text("OK"),
                ),
              ],
            );
          },
        );
      },
    );

    setState(() {}); // refresh parent text field
  }


  @override
  Widget build(BuildContext context) {
    return isLoading
        ? const Center(child: CircularProgressIndicator())
        : GestureDetector(
      onTap: _openMultiSelectDialog,
      child: AbsorbPointer(
        child: TextFormField(
          controller: widget.usersController,
          decoration: InputDecoration(
            labelText: "Users",
            hintText: "Select Users",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            suffixIcon: const Icon(Icons.arrow_drop_down),
          ),
        ),
      ),
    );
  }
}
