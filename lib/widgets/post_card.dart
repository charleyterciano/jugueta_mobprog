import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'app_image.dart';
import 'custom_text.dart';

// One post in the newsfeed: avatar, name, date, post text,
// an optional image, and the like, comment, and share row.
// Enhancement 1: the image area uses the Image widget.
// Enhancement 2: the avatar uses a profile image.
// Enhancement 3: the like and comment buttons are widgets.

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.imageAsset,
    this.avatarAsset,
    required this.onLike,
  });

  final String authorName;
  final String date;
  final String text;
  final int likes;
  final String? imageAsset;
  final String? avatarAsset;
  final VoidCallback onLike;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      color: AppColors.surface,
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar, name, and date.
            Row(
              children: [
                // CHANGE 1: the avatar now handles asset images, network
                // images, and empty values.
                CircleAvatar(
                  radius: 20.r,
                  backgroundColor: AppColors.lightGrey,
                  child: (avatarAsset == null || avatarAsset!.trim().isEmpty)
                      ? const Icon(Icons.person, color: AppColors.grey)
                      : ClipOval(
                          child: AppImage(
                            path: avatarAsset,
                            width: 40.r,
                            height: 40.r,
                          ),
                        ),
                ),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: authorName,
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                    ),
                    CustomText(text: date, fontSize: 13, color: AppColors.grey),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.more_horiz, color: AppColors.grey),
              ],
            ),
            SizedBox(height: 10.h),
            CustomText(text: text, color: AppColors.white),
            // Post text.
            SizedBox(height: 10.h),
            // CHANGE 2: the post image handles asset images, network
            // images, and broken or empty values (grey fallback).
            // It shows only when the post has an image value.
            if (imageAsset != null && imageAsset!.trim().isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: AppImage(
                  path: imageAsset,
                  width: double.infinity,
                  height: 200.h,
                ),
              ),
            SizedBox(height: 10.h),
            // Likes, comments, and shares.
            Row(
              children: [
                const Icon(
                  Icons.thumb_up,
                  color: AppColors.picxelOrange,
                  size: 18,
                ),
                SizedBox(width: 4.w),
                CustomText(text: '$likes', color: AppColors.white),
                const Spacer(),
                const CustomText(
                  text: '42 Comments   5 Shares',
                  fontSize: 13,
                  color: AppColors.grey,
                ),
              ],
            ),
            const Divider(color: AppColors.lightGrey), // add color
            // Like, Comment, and Share buttons.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _ActionButton(
                  icon: Icons.thumb_up_outlined,
                  label: 'Like',
                  onTap: onLike,
                ),
                _ActionButton(
                  icon: Icons.comment_outlined,
                  label: 'Comment',
                  onTap: () {},
                ),
                _ActionButton(
                  icon: Icons.share_outlined,
                  label: 'Share',
                  onTap: () {},
                ),
              ],
            ),
            SizedBox(height: 8.h),
            // Write a comment field.
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.lightGrey,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: const CustomText(
                text: 'Write a comment...',
                color: AppColors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// A small like, comment, or share button.
class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, color: AppColors.grey, size: 20),
          SizedBox(width: 6.w),
          CustomText(text: label, color: AppColors.grey),
        ],
      ),
    );
  }
}
