import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart';
import 'package:path_provider/path_provider.dart';
import 'package:vika_admin/components/core/utils/file_download_manager.dart';
import 'package:vika_admin/components/screens/edit_tasks_screen/widgets/inherited/edit_task_inherited.dart';
import 'package:vika_lib/vika_lib.dart';

class AudioTile extends StatefulWidget {
  final UploadedFileModel audio;
  final int? taskID;
  final void Function(int audioID, String name)? onNameChanged;
  final void Function(int audioID)? onDelete;

  const AudioTile({
    super.key,
    required this.audio,
    this.taskID,
    this.onNameChanged,
    this.onDelete,
  });

  @override
  State<AudioTile> createState() => _AudioTileState();
}

class _AudioTileState extends State<AudioTile> {
  Future<void> _decodeAudio() async {
    final bytes = base64.decode(widget.audio.stringifiedUint8ListFile);
    _tempDir = "${(await getTemporaryDirectory()).path}/${widget.audio.name}";
    final tempAudioFile = File(_tempDir);
    await tempAudioFile.writeAsBytes(bytes);
  }

  Future<void> toggleAudioPlayback() async {
    if (_isPlaying) {
      await _player.pause();
    } else if (_player.state.position > Duration.zero) {
      await _player.play();
    } else {
      await _player.open(Media(_tempDir));
    }
    setState(() {
      _isPlaying = !_isPlaying;
    });
  }

  bool _isPlaying = false, _editingName = false;
  final _player = Player();
  late String _tempDir;
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _decodeAudio();
    _player.stream.completed.listen((completed) {
      if (completed) {
        setState(() {
          _isPlaying = false;
        });
      }
    });
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  (String, String) separate({ required String fileName }) {
    int lastDotIndex = fileName.lastIndexOf('.');
    if (lastDotIndex == -1) {
      return (fileName, '');
    }
    return (fileName.substring(0, lastDotIndex), fileName.substring(lastDotIndex + 1));
  }

  @override
  Widget build(BuildContext context) {
    final data = EditTaskInherited.of(context);
    final (name, ext) = separate(fileName: widget.audio.name);
    _controller.text = name;
    return ListTile(
      contentPadding: const EdgeInsets.all(0),
      onTap: () async => toggleAudioPlayback(),
      leading: IconButton(
        tooltip: _isPlaying ? 'Пауза' : 'Воспроизведение',
        onPressed: () async => toggleAudioPlayback(),
        icon: Icon(_isPlaying ? Icons.pause_circle_outline : Icons.play_circle_filled_sharp)
      ),
      title: _editingName
      ? TextFormField(
        controller: _controller,
        decoration: InputDecoration(
          border: const OutlineInputBorder(),
          labelText: 'Название аудиозаписи',
          suffixIcon: IconButton(
            onPressed: () {
              final newName = '${_controller.value.text}.$ext';
              if (widget.onNameChanged != null) {
                widget.onNameChanged!(widget.audio.id, newName);
              } else {
                data?.onChangeAudioName(widget.taskID!, widget.audio.id, newName);
              }
              setState(() => _editingName = false);
            },
            icon: const Icon(Icons.done)
          )
        ),
      )
      : Text(widget.audio.name),
      trailing: widget.taskID != null || widget.onDelete != null
      ? PopupMenuButton(
        tooltip: 'Доп. действия',
        itemBuilder: (_) => [
          PopupMenuItem(
            onTap: () => setState(() => _editingName = true),
            child: const ListTile(
              leading: Icon(Icons.edit),
              title: Text('Изменить название')
            )
          ),
          PopupMenuItem(
            onTap: () async {
              await FileDownloadManager.downloadFile(file: widget.audio);
            },
            child: const ListTile(
              leading: Icon(Icons.download),
              title: Text('Скачать')
            )
          ),
          PopupMenuItem(
            onTap: () {
              if (widget.onDelete != null) {
                widget.onDelete!(widget.audio.id);
              } else {
                data?.onDeleteAudio(widget.taskID!, widget.audio.id);
              }
            },
            child: const ListTile(
              leading: Icon(Icons.delete, color: Colors.red),
              title: Text('Удалить')
            )
          )
        ],
      )
      : IconButton(
        icon: const Icon(Icons.download),
        onPressed: () async {
          await FileDownloadManager.downloadFile(file: widget.audio);
        }
      )
    );
  }
}