import 'dart:async';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart';
import 'package:vika_lib/vika_lib.dart';

class PdfGenerator {
  MultiPage _getMultiPage({
    required String teamClassName,
    required String competitionName,
    required TaskModel task,
    required Uint8List byteList,
    required Font font,
    required bool isMain
  }) => MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const EdgeInsets.all(30),
      build: (context) => [
        Header(
          child: Padding(
            padding: const EdgeInsets.all(3),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image(
                      MemoryImage(byteList),
                      width: 30,
                      height: 30
                    ),
                    SizedBox(width: 10),
                    Text(
                      "Тактикул.РФ",
                      style: TextStyle(
                        fontSize: 10,
                        font: font
                      )
                    )
                  ]
                ),
                Text(
                  competitionName,
                  style: TextStyle(
                    font: font,
                    fontSize: 12,
                    fontWeight: FontWeight.bold
                  )
                )
              ]
            )
          )
        ),
        SizedBox(height: 10),
        Paragraph(
          text: "Класс \"$teamClassName\"",
          style: TextStyle(
            fontSize: 12,
            font: font
          )
        ),
        Container(
          alignment: Alignment.center,
          child: Text(
            "${task.serialNumber}: ${task.name!.toUpperCase()}",
            style: TextStyle(
              fontSize: 18,
              font: font
            )
          ),
        ),
        SizedBox(height: 20),
        Paragraph(
          text: "Брифинг:",
          style: TextStyle(
            fontSize: 15,
            font: font
          )
        ),
        Paragraph(
          text: isMain ? task.mainBriefing : task.formalBriefing != null && task.formalBriefing!.isNotEmpty ? task.formalBriefing : task.mainBriefing,
          textAlign: TextAlign.justify,
          style: TextStyle(
            fontSize: 12,
            font: font
          )
        ),
        if (task.enemyInfo != null && task.enemyInfo!.isNotEmpty)
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              Paragraph(
                text: "Информация о противнике:",
                style: TextStyle(
                  fontSize: 15,
                  font: font
                ),
              ),
              Paragraph(
                text: task.enemyInfo,
                style: TextStyle(
                  fontSize: 12,
                  font: font
                )
              )
            ]
          ),
        if (task.actions.isNotEmpty)
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              Paragraph(
                text: "Дополнительные задания",
                style: TextStyle(
                  fontSize: 15,
                  font: font
                )
              ),
              ...List.generate(
                task.actions.length,
                (index) => Bullet(
                  text: task.actions[index].name,
                  style: TextStyle(
                    fontSize: 12,
                    font: font
                  )
                )
              )
            ]
          ),
          if (task.passCode != null && task.passCode!.isNotEmpty)
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20),
                Paragraph(
                  text: "Завершить задание:",
                  style: TextStyle(
                    fontSize: 15,
                    font: font
                  )
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BarcodeWidget(
                      data: task.passCode!,
                      barcode: Barcode.qrCode(),
                      width: 50,
                      height: 50
                    ),
                    SizedBox(width: 20),
                    Paragraph(
                      text: task.passCode,
                      style: TextStyle(
                        fontSize: 12,
                        font: font
                      )
                    ),
                  ]
                )
              ]
            ),
          if (task.hiddenBriefing != null)
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20),
                Paragraph(
                  text: "Скрытый брифинг:",
                  style: TextStyle(
                    fontSize: 15,
                    font: font
                  )
                ),
                SizedBox(height: 8),
                BarcodeWidget(
                  data: HiddenBriefingModel.qrPayload(task.id),
                  barcode: Barcode.qrCode(),
                  width: 80,
                  height: 80
                ),
              ]
            )
      ],
    );

  Future<Document> generateTaskPDF({
    required TaskModel task,
    required bool isMain,
    required String teamClassName,
    required String competitionName
  }) async {
    final tacticoolLogoBytes = await rootBundle.load("assets/logos/tacticul.jpg");
    final byteList = tacticoolLogoBytes.buffer.asUint8List();
    final ttf = await rootBundle.load('fonts/roboto_reg.ttf');
    final font = Font.ttf(ttf);

    final pdf = Document();
    pdf.addPage(_getMultiPage(
      teamClassName: teamClassName,
      competitionName: competitionName,
      task: task,
      byteList: byteList,
      font: font,
      isMain: isMain
    ));
    return pdf;
  }

  Future<Document> generateTeamClassPDF({
    required List<TaskModel> tasks,
    required String teamClassName,
    required String competitionName
  }) async {
    final tacticoolLogoBytes = await rootBundle.load("assets/logos/tacticul.jpg");
    final byteList = tacticoolLogoBytes.buffer.asUint8List();
    final ttf = await rootBundle.load('fonts/roboto_reg.ttf');
    final font = Font.ttf(ttf);

    final pdf = Document();
    for (final task in tasks) {
      if (task.isEnding) {
        continue;
      }
      pdf.addPage(_getMultiPage(
        teamClassName: teamClassName,
        competitionName: competitionName,
        task: task,
        byteList: byteList,
        font: font,
        isMain: true
      ));
      if (task.formalBriefing != null && task.formalBriefing!.isNotEmpty) {
        pdf.addPage(_getMultiPage(
        teamClassName: teamClassName,
        competitionName: competitionName,
        task: task,
        byteList: byteList,
        font: font,
        isMain: false
      ));
      }
    }
    return pdf;
  }
}