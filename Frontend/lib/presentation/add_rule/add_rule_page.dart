import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'add_form/add_form_controller.dart';
import 'add_form/add_form_pop_up.dart';

class AddRulePage extends StatelessWidget {
  const AddRulePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TextButton(
            onPressed: () async {
              await showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AddFormPopUp(
                    onAddForm: (formList) {
                      print('selected form list: ${formList.length}');
                    },x
                  );
                },
              );
            },
            child: const Text('Press to open add form')),
      ),
    );
  }
}
