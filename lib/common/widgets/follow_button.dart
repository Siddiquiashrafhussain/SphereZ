import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sphere/features/app_store/controllers/user_controller.dart';

class FollowButton extends StatefulWidget {
  final bool initialIsFollowing;
  final VoidCallback? onToggle;
  final Widget? customFollowWidget;
  final Widget? customFollowingWidget;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;
  final String? userId;

  const FollowButton({
    super.key,
    this.initialIsFollowing = false,
    this.onToggle,
    this.customFollowWidget,
    this.customFollowingWidget,
    this.padding,
    this.borderRadius,
    this.userId,
  });

  @override
  State<FollowButton> createState() => _FollowButtonState();
}

class _FollowButtonState extends State<FollowButton> {
  late bool _localIsFollowing;

  @override
  void initState() {
    super.initState();
    _localIsFollowing = widget.initialIsFollowing;
    
    // Sync initial state to controller if a userId is provided
    if (widget.userId != null) {
      if (widget.initialIsFollowing && !UserController.instance.isFollowing(widget.userId!)) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          UserController.instance.followedUsers.add(widget.userId!);
        });
      }
    }
  }

  void _toggle() {
    if (widget.userId != null) {
      UserController.instance.toggleFollow(widget.userId!);
    } else {
      setState(() {
        _localIsFollowing = !_localIsFollowing;
      });
    }
    
    if (widget.onToggle != null) {
      widget.onToggle!();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.userId != null) {
      return Obx(() {
        final isFollowing = UserController.instance.isFollowing(widget.userId!);
        return _buildButton(isFollowing, context);
      });
    } else {
      return _buildButton(_localIsFollowing, context);
    }
  }

  Widget _buildButton(bool isFollowing, BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (isFollowing) {
      if (widget.customFollowingWidget != null) {
        return GestureDetector(
          onTap: _toggle,
          child: widget.customFollowingWidget,
        );
      }

      return GestureDetector(
        onTap: _toggle,
        child: Container(
          padding: widget.padding ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF262626) : const Color(0xFFEFEFEF),
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 8.0),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Following',
                style: TextStyle(
                  color: isDark ? Colors.white : Colors.black,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Inter',
                ),
              ),
              const SizedBox(width: 4),
              Icon(Icons.keyboard_arrow_down, size: 16, color: isDark ? Colors.white : Colors.black),
            ],
          ),
        ),
      );
    } else {
      if (widget.customFollowWidget != null) {
        return GestureDetector(
          onTap: _toggle,
          child: widget.customFollowWidget,
        );
      }

      return GestureDetector(
        onTap: _toggle,
        child: Container(
          padding: widget.padding ?? const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFF0095F6),
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 8.0),
          ),
          child: const Text(
            'Follow',
            style: TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              fontFamily: 'Inter',
            ),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }
  }
}
