import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'home_viewmodel.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<HomeViewModel>.reactive(
      viewModelBuilder: () => HomeViewModel(),
      builder: (context, model, child) => Scaffold(
        appBar: AppBar(title: const Text("Fingerprint Scan App")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              model.isAuthenticated
                  ? const Icon(Icons.check_circle, size: 100, color: Colors.green)
                  : const Icon(Icons.fingerprint, size: 100, color: Colors.grey),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => model.authenticate(),
                child: const Text("Authenticate"),
              ),
              const SizedBox(height: 20),
              Text(model.status, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}