import 'package:flutter/material.dart';

class RobustImage extends StatelessWidget {
  final String? imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Widget? placeholder;
  final Widget? errorWidget;
  final BorderRadius? borderRadius;
  final Color? backgroundColor;
  final String? fallbackText;
  final IconData? fallbackIcon;

  const RobustImage({
    super.key,
    this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.placeholder,
    this.errorWidget,
    this.borderRadius,
    this.backgroundColor,
    this.fallbackText,
    this.fallbackIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        color: backgroundColor ?? Colors.grey[300],
      ),
      child: ClipRRect(
        borderRadius: borderRadius ?? BorderRadius.zero,
        child: _buildImageContent(),
      ),
    );
  }

  Widget _buildImageContent() {
    // If no image URL, show fallback
    if (imageUrl == null || imageUrl!.isEmpty) {
      return _buildFallbackWidget();
    }

    // Check if it's a placeholder URL that might fail
    if (_isPlaceholderUrl(imageUrl!)) {
      return _buildFallbackWidget();
    }

    return Image.network(
      imageUrl!,
      width: width,
      height: height,
      fit: fit,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return _buildLoadingWidget();
      },
      errorBuilder: (context, error, stackTrace) {
        return _buildFallbackWidget();
      },
    );
  }

  Widget _buildFallbackWidget() {
    if (errorWidget != null) return errorWidget!;
    
    return Container(
      width: width,
      height: height,
      color: backgroundColor ?? Colors.grey[300],
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (fallbackIcon != null)
              Icon(
                fallbackIcon,
                size: (width != null && height != null) 
                    ? (width! < height! ? width! * 0.4 : height! * 0.4)
                    : 40,
                color: Colors.grey[600],
              ),
            if (fallbackText != null && fallbackText!.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                fallbackText!,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingWidget() {
    if (placeholder != null) return placeholder!;
    
    return Container(
      width: width,
      height: height,
      color: backgroundColor ?? Colors.grey[200],
      child: Center(
        child: SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(Colors.grey[400]!),
          ),
        ),
      ),
    );
  }

  bool _isPlaceholderUrl(String url) {
    return url.contains('via.placeholder.com') || 
           url.contains('placeholder.com') ||
           url.contains('picsum.photos') ||
           url.contains('loremflickr.com');
  }
}

class RobustAvatar extends StatelessWidget {
  final String? imageUrl;
  final double radius;
  final String? fallbackText;
  final IconData? fallbackIcon;
  final Color? backgroundColor;
  final Color? textColor;

  const RobustAvatar({
    super.key,
    this.imageUrl,
    this.radius = 20,
    this.fallbackText,
    this.fallbackIcon,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: backgroundColor ?? Colors.blue.withOpacity(0.1),
      backgroundImage: _shouldShowImage() ? NetworkImage(imageUrl!) : null,
      child: _shouldShowImage() 
          ? null 
          : _buildFallbackContent(),
    );
  }

  Widget _buildFallbackContent() {
    if (fallbackIcon != null) {
      return Icon(
        fallbackIcon,
        size: radius * 0.8,
        color: textColor ?? Colors.blue,
      );
    }

    if (fallbackText != null && fallbackText!.isNotEmpty) {
      return Text(
        fallbackText![0].toUpperCase(),
        style: TextStyle(
          color: textColor ?? Colors.blue,
          fontSize: radius * 0.6,
          fontWeight: FontWeight.bold,
        ),
      );
    }

    return Icon(
      Icons.person,
      size: radius * 0.8,
      color: textColor ?? Colors.grey[600],
    );
  }

  bool _shouldShowImage() {
    if (imageUrl == null || imageUrl!.isEmpty) return false;
    
    // Don't try to load placeholder URLs
    if (imageUrl!.contains('via.placeholder.com') || 
        imageUrl!.contains('placeholder.com') ||
        imageUrl!.contains('picsum.photos') ||
        imageUrl!.contains('loremflickr.com')) {
      return false;
    }
    
    return true;
  }
}
