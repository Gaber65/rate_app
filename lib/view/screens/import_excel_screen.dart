import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:excel/excel.dart';
import 'dart:io';

import 'package:rate_app/model/student_info_model.dart';
import 'package:uuid/uuid.dart';

Future<List<List<dynamic>>> importExcel() async {
  FilePickerResult? result = await FilePicker.platform.pickFiles(
    type: FileType.custom,
    allowedExtensions: ['xlsx'], // Add any other extensions you want to support
  );

  if (result != null) {
    File file = File(result.files.single.path!);
    var bytes = await file.readAsBytes();
    var excel = Excel.decodeBytes(bytes);
    var sheet = excel['Sheet1']; // Assuming the sheet name is 'Sheet1'
    for (var table in excel.tables.keys) {
      for (var row in excel.tables[table]!.rows) {
        if (row[0]?.rowIndex == 0) continue;
        var studentName = row[0]?.value.toString() ;
        var age = int.tryParse(row[1]!.value.toString()) ?? 0;
        var address = row[2]?.value.toString() ;
        var whatsapp = row[3]?.value.toString();
        var level = row[4]?.value.toString();
        var gender = row[5]?.value.toString();
        var done = bool.tryParse(row[6]!.value.toString())??false;
        var DegreeOfConservation = double.tryParse(row[7]!.value.toString())??0;
        var TajweedDegree = double.tryParse(row[8]!.value.toString())?? 0;
        var uuid = Uuid();
        String id = uuid.v4();
        StudentInfoModel studentInfo = StudentInfoModel(
          studentName: studentName ?? '',
          age: age,
          id: id,
          address: address??'',
          whatsapp: whatsapp??'',
          level: level??'',
          gender: gender??'',
          done: done,
          DegreeOfConservation: DegreeOfConservation,
          TajweedDegree: TajweedDegree,
        );
        await FirebaseFirestore.instance
            .collection('students')
        .doc(id)
            .set(studentInfo.toJson());
        print(studentInfo.studentName);

        print(
            'aaaaaaa SSSSSSSSSSSSSSSSSSSSSSSSS FFFFFFFFFFFFFFFFFFFF GGGGGGGGGGGGGGGGGGGGGG SSSSSSSSSSSSSS  FFFF');
      }
    }

    return [];
  } else {
    // User canceled file picking
    print('File picking canceled by user');
    return [];
  }
}

class ImportExcelScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Import Excel Data'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            List<List<dynamic>> data = await importExcel();
            // Use the imported data as needed
            print(data);
          },
          child: Text('Import Excel'),
        ),
      ),
    );
  }
}
