import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_cubit_crud/cubit/users_cubit.dart';
import 'package:flutter_cubit_crud/models/users_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,

      appBar: AppBar(
        title: Text("Home Page"),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),

      body: BlocBuilder<UsersCubit, UsersState>(
        builder: (context, state) {
          switch (state.runtimeType) {
            /// 🔄 LOADING
            case LoadingState:
              return const Center(child: CircularProgressIndicator());

            case SuccessState:
              final successState = state as SuccessState;

              return ListView.builder(
                itemCount: successState.users.length,
                itemBuilder: (context, index) {
                  final user = successState.users[index];

                  return Card(
                    color: Theme.of(
                      context,
                    ).colorScheme.surfaceContainerHighest,
                    elevation: 5,
                    margin: EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(10),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              user.imgUrl,
                              height: 200,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const SizedBox(
                                  height: 200,
                                  child: Center(
                                    child: Icon(Icons.broken_image, size: 60),
                                  ),
                                );
                              },
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(user.subtitle, style: TextStyle(fontSize: 15)),
                          Divider(color: Colors.grey, thickness: 2),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              ElevatedButton(
                                onPressed: () {
                                  _showEdit(user);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Theme.of(
                                    context,
                                  ).colorScheme.primary,
                                  foregroundColor: Theme.of(
                                    context,
                                  ).colorScheme.onPrimary,
                                ),
                                child: const Text("Edit"),
                              ),

                              const SizedBox(width: 25),
                              ElevatedButton(
                                onPressed: () {
                                  context.read<UsersCubit>().deleteData(user.id);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Theme.of(
                                    context,
                                  ).colorScheme.primary,
                                  foregroundColor: Theme.of(
                                    context,
                                  ).colorScheme.onPrimary,
                                ),
                                child: const Text("Delete"),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );

            case ErrorState:
              final errorState = state as ErrorState;
              return Center(
                child: Text(
                  errorState.message,
                  style: const TextStyle(color: Colors.red),
                ),
              );

            default:
              return const Center(child: Text("No data available"));
          }
        },
      ),
    );
  }

  void _showEdit(UserModel user) {
    final _formKey = GlobalKey<FormState>();

    String title = user.title;
    String subtitle = user.subtitle;
    String imgUrl = user.imgUrl;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Edit User"),
          content: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  initialValue: user.title,
                  onSaved: (value) => title = value!,
                  decoration: const InputDecoration(labelText: "Title"),
                ),
                TextFormField(
                  initialValue: user.subtitle,
                  onSaved: (value) => subtitle = value!,
                  decoration: const InputDecoration(labelText: "Subtitle"),
                ),
                TextFormField(
                  initialValue: user.imgUrl,
                  onSaved: (value) => imgUrl = value!,
                  decoration: const InputDecoration(labelText: "Image URL"),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                _formKey.currentState!.save();

                context.read<UsersCubit>().updateData(
                  title,
                  imgUrl,
                  subtitle,
                  user.id,
                );

                Navigator.pop(context);
              },
              child: const Text("Update"),
            ),
          ],
        );
      },
    );
  }
}
