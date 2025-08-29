import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:video_player/video_player.dart';
import '../../../../common_widgets/waiting_widget.dart';

class FeedVideoPlayerWidget extends StatefulWidget {
  final String videoPath;

  const FeedVideoPlayerWidget({super.key, required this.videoPath});

  @override
  State<FeedVideoPlayerWidget> createState() => _FeedVideoPlayerWidgetState();
}

class _FeedVideoPlayerWidgetState extends State<FeedVideoPlayerWidget> {
  late VideoPlayerController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoPath))
      ..initialize().then((_) {
        setState(() {
          _isLoading = false;
        });
        _controller.pause();
      });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        NavigationService.navigateToWithArgs(Routes.fullScreenVideoPlayer, {
          "videoPath": widget.videoPath,
        });
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8.r),
        child:
            _isLoading
                ? const Center(child: WaitingWidget())
                : Stack(
                  alignment: Alignment.center,
                  children: [
                    AspectRatio(
                      aspectRatio: _controller.value.aspectRatio,
                      child: VideoPlayer(_controller),
                    ),
                    Container(
                      color: Colors.black26,
                      child: Icon(
                        Icons.play_arrow,
                        size: 30.sp,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
