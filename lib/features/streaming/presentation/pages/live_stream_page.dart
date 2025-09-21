import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';

import '../bloc/streams_bloc.dart';
import '../bloc/streams_event.dart';
import '../bloc/streams_state.dart';
import '../widgets/chat_overlay.dart';
import '../widgets/stream_info_overlay.dart';

class LiveStreamPage extends StatefulWidget {
  final String streamId;

  const LiveStreamPage({
    super.key,
    required this.streamId,
  });

  @override
  State<LiveStreamPage> createState() => _LiveStreamPageState();
}

class _LiveStreamPageState extends State<LiveStreamPage> {
  VideoPlayerController? _videoController;
  ChewieController? _chewieController;
  bool _isChatVisible = true;
  bool _isInfoVisible = true;

  @override
  void initState() {
    super.initState();
    context.read<StreamsBloc>().add(LoadStream(widget.streamId));
  }

  @override
  void dispose() {
    _videoController?.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  void _initializeVideoPlayer(String streamUrl) {
    _videoController?.dispose();
    _chewieController?.dispose();

    _videoController = VideoPlayerController.networkUrl(Uri.parse(streamUrl));
    _chewieController = ChewieController(
      videoPlayerController: _videoController!,
      autoPlay: true,
      looping: false,
      showControls: true,
      showOptions: false,
      materialProgressColors: ChewieProgressColors(
        playedColor: Colors.red,
        handleColor: Colors.red,
        backgroundColor: Colors.grey,
        bufferedColor: Colors.lightGreen,
      ),
    );

    _videoController!.initialize().then((_) {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: BlocListener<StreamsBloc, StreamsState>(
        listener: (context, state) {
          if (state is StreamLoaded) {
            _initializeVideoPlayer(state.stream.streamUrl);
          } else if (state is StreamsError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: BlocBuilder<StreamsBloc, StreamsState>(
          builder: (context, state) {
            if (state is StreamsLoading) {
              return const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              );
            } else if (state is StreamLoaded) {
              return _buildStreamContent(state);
            } else if (state is StreamsError) {
              return _buildErrorState(state.message);
            } else {
              return const Center(
                child: Text(
                  'Stream not found',
                  style: TextStyle(color: Colors.white),
                ),
              );
            }
          },
        ),
      ),
    );
  }

  Widget _buildStreamContent(StreamLoaded state) {
    return Stack(
      children: [
        // Video Player
        Center(
          child: _chewieController != null &&
                  _chewieController!.videoPlayerController.value.isInitialized
              ? Chewie(controller: _chewieController!)
              : const Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
        ),

        // Stream Info Overlay
        if (_isInfoVisible)
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            left: 10,
            right: 10,
            child: StreamInfoOverlay(
              stream: state.stream,
              viewerCount: state.viewerCount,
              onClose: () => setState(() => _isInfoVisible = false),
            ),
          ),

        // Chat Overlay
        if (_isChatVisible)
          Positioned(
            right: 10,
            top: MediaQuery.of(context).padding.top + 60,
            bottom: 100,
            child: ChatOverlay(
              streamId: widget.streamId,
              messages: state.messages,
              onSendMessage: (message) {
                context.read<StreamsBloc>().add(
                      SendChatMessage(
                        streamId: widget.streamId,
                        message: message,
                      ),
                    );
              },
              onClose: () => setState(() => _isChatVisible = false),
            ),
          ),

        // Control Buttons
        Positioned(
          bottom: 20,
          right: 20,
          child: Column(
            children: [
              // Chat Toggle
              FloatingActionButton(
                mini: true,
                backgroundColor: Colors.black54,
                onPressed: () => setState(() => _isChatVisible = !_isChatVisible),
                child: Icon(
                  _isChatVisible ? Icons.chat : Icons.chat_bubble_outline,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              // Info Toggle
              FloatingActionButton(
                mini: true,
                backgroundColor: Colors.black54,
                onPressed: () => setState(() => _isInfoVisible = !_isInfoVisible),
                child: Icon(
                  _isInfoVisible ? Icons.info : Icons.info_outline,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),

        // Back Button
        Positioned(
          top: MediaQuery.of(context).padding.top + 10,
          left: 10,
          child: FloatingActionButton(
            mini: true,
            backgroundColor: Colors.black54,
            onPressed: () => Navigator.of(context).pop(),
            child: const Icon(
              Icons.arrow_back,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildErrorState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline,
            size: 64,
            color: Colors.red,
          ),
          const SizedBox(height: 16),
          Text(
            'Error loading stream',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.white,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            message,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white70,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              context.read<StreamsBloc>().add(LoadStream(widget.streamId));
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}
