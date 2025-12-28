import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hive_project/main.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black, foregroundColor: Colors.white),
            onPressed: () async {
              // CollectionBox users = await collection.openBox<Student>('users');
              // CollectionBox admin = await collection.openBox('admin');

              // await users.put('name', 'Mohammad');
              // await admin.put('age', "24");
              // var myBox = Hive.box('mybox');

              // await myBox.put('isLogged', true);
              // await myBox.put('email', 'bahlaq57@gmail.com');
              // await myBox.put('token', 'dsvkdfvbkfhdvk');
              // await myBox
              //     .putAll({'email': "bahlaq57@gmail.com", "isLogged": "true"});

              // myBox.add({"key": "value"});
              // myBox.addAll([
              //   {"key": "value"},
              //   {"key2": "value2"}
              // ]);

              await myBox.add(Student(name: "Ahmad", age: 25).toJson());
              await myBox.putAll(Student(name: "Ahmad", age: 25).toJson());

              // await myBox.add({"name": "Mohammad", "age": 26});
              // await myBox.add({"name": "Ali", "age": 27});
              // await myBox.add({"name": "Khaled", "age": 28});
              // await myBox.add({"name": "Yazan", "age": 29});
              // await myBox.add({"name": "Wael", "age": 30});
              // await myBox.add({"id": "2656", "image": "dfvkln"});
              // await myBox.add({"id": "2656", "image": "dfvkln"});

              // await myBox.addAll([
              //   {"name": "Ahmad", "age": 25},
              //   {"name": "Mohammad", "age": 26},
              //   {"name": "Ali", "age": 27},
              //   {"name": "Khaled", "age": 28},
              //   {"name": "Yazan", "age": 29},
              //   {"name": "Wael", "age": 30},
              //   {"name": "Ahmad", "age": 25},
              //   {"name": "Mohammad", "age": 26},
              // ]);

              // await myBox.add([
              //   {"name": "Ahmad", "age": 25},
              //   {"name": "Mohammad", "age": 26},
              //   {"name": "Ali", "age": 27},
              //   {"name": "Khaled", "age": 28},
              //   {"name": "Yazan", "age": 29},
              //   {"name": "Wael", "age": 30},
              // ]);

              // myBox.add(Student()); //needs adapter
            },
            child: const Text('Put'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue, foregroundColor: Colors.white),
            onPressed: () async {
              // CollectionBox users = await collection.openBox('users');
              // CollectionBox admin = await collection.openBox('admin');
              // log(await users.get('name'));
              // log(await admin.get('age'));

              // log(myBox.get('isLogged').toString());
              // log(myBox.get('email').toString());
              // log(myBox.get('token').toString());

              log(myBox.keys.toList().toString());
              log(myBox.values.toList().toString());
            },
            child: const Text('Get'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red, foregroundColor: Colors.white),
            onPressed: () async {
              // CollectionBox users = await collection.openBox('users');
              // CollectionBox admin = await collection.openBox('admin');
              // users.clear();
              // admin.clear();

              // myBox.deleteAll(['email', 'isLogged']);
              // myBox.delete("isLogged");

              myBox.clear();
            },
            child: const Text('Delete'),
          )
        ],
      ),
    );
  }
}

class Student {
  String? name;
  int? age;

  Student({this.name, this.age});

  factory Student.fromJson(Map<String, dynamic> json) => Student(
        name: json['name'],
        age: json['age'],
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'age': age,
      };
}
