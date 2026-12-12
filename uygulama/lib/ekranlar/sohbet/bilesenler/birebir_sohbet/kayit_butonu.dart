import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

class RecordButton extends StatefulWidget {
  const RecordButton({
    super.key,
    required this.recordingStartedCallback,
    required this.recordingFinishedCallback,
  });

  final void Function() recordingStartedCallback;
  final void Function(String) recordingFinishedCallback;

  @override
  RecordButtonState createState() => RecordButtonState();
}

class RecordButtonState extends State<RecordButton> {
  bool _isRecording = false;
  final _audioRecorder = AudioRecorder(); // cyraenn: record 7 API

  Future<void> _start() async {
    try {
      if (await _audioRecorder.hasPermission()) {
        widget.recordingStartedCallback();
        final klasor = await getTemporaryDirectory();
        final yol = '${klasor.path}/ses_${DateTime.now().millisecondsSinceEpoch}.m4a';
        await _audioRecorder.start(const RecordConfig(), path: yol);

        bool isRecording = await _audioRecorder.isRecording();
        setState(() {
          _isRecording = isRecording;
        });
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> _stop() async {
    final path = await _audioRecorder.stop();
    if (path != null) widget.recordingFinishedCallback(path);

    setState(() => _isRecording = false);
  }

  @override
  void dispose() {
    _audioRecorder.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        _isRecording ? Icons.stop : Icons.mic,
        color: _isRecording
            ? Colors.red.withOpacity(0.3)
            : Colors.black,
      ),
      onPressed: _isRecording ? _stop : _start,
    );
  }
}