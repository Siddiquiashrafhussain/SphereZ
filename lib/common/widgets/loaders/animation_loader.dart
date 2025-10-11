import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../../util/constants/colors.dart';
import '../../../util/constants/sizes.dart';
class TAnimationLoaderWidget extends StatelessWidget {

  const TAnimationLoaderWidget({
    super.key,
    required this.text,
    required this.animation,
    this.showAction =false,
    this.actionText,
    this.onActionPressed,

  });

  final String text;
  final String animation;
  final bool showAction;
  final String? actionText;
  final VoidCallback? onActionPressed;


  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset('assets/animation/Animation-1736581351122.json', width: MediaQuery.of(context).size.width*0.8),

          const SizedBox(height: TSizes.defaultSpace),

          showAction
          ? SizedBox(
            width: 250,
            child: OutlinedButton(
                onPressed: onActionPressed,
                style: OutlinedButton.styleFrom(backgroundColor: SColors.dark),
                child: Text(
                  actionText!,
                  style: Theme.of(context).textTheme.bodyMedium!.apply(color: SColors.light),

                )
            ),
          )
          :const SizedBox(),
        ],
      ),
    );
  }
}
