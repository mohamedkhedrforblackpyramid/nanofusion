# Image Loading Guide - NanoFusion App

## 🖼️ How Image Loading Works

### 1. **Static Images**
The app uses high-quality static images from Unsplash:

```dart
// Examples of images used
'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=800&auto=format&fit=crop&q=80'
'https://images.unsplash.com/photo-1544636331-e26879cd4d9b?w=800&auto=format&fit=crop&q=80'
'https://images.unsplash.com/photo-1492144534655-ae79c964c9d7?w=800&auto=format&fit=crop&q=80'
```

### 2. **Dynamic Images**
When API Ninjas is enabled, images are generated based on car make and model:

```dart
// Generate car image based on make and model
final imageUrl = ApiService.generateCarImageUrl('toyota', 'camry');
// Result: https://source.unsplash.com/500x300/?toyota%20camry%20car&auto=format&fit=crop&q=80
```

### 3. **Fallback Images**
In case of API failure, fallback images are used:

```dart
static List<String> getFallbackCarImages() {
  return [
    'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=500&auto=format&fit=crop&q=80',
    'https://images.unsplash.com/photo-1544636331-e26879cd4d9b?w=500&auto=format&fit=crop&q=80',
    // ... more images
  ];
}
```

## 🔧 Image Loading Settings

### **CachedNetworkImage**
The app uses `CachedNetworkImage` for performance optimization:

```dart
CachedNetworkImage(
  imageUrl: imageUrl,
  width: double.infinity,
  height: 200,
  fit: BoxFit.cover,
  placeholder: (context, url) => Container(
    color: AppColors.grey200,
    child: const Center(
      child: CircularProgressIndicator(),
    ),
  ),
  errorWidget: (context, url, error) => Container(
    color: AppColors.grey200,
    child: const Icon(Icons.error),
  ),
)
```

### **Loading Indicators**
- **Placeholder**: Shows while loading the image
- **Error Widget**: Shows when loading fails
- **Loading State**: General loading state

## 📱 Image Display Locations

### 1. **Home Screen**
- Main image carousel (5 images)
- Service images
- Statistics images

### 2. **Gallery Screen**
- Photo gallery (Photos Tab)
- Video gallery (Videos Tab)
- Full-screen image view on tap

### 3. **Car Gallery Screen**
- Popular car images
- Luxury car images
- Sports car images

### 4. **Services Screen**
- Different service images
- Detail images

## 🚀 Performance Optimization

### **Image Caching**
- Images are cached in memory
- Faster loading for cached images
- Data usage optimization

### **Quality Optimization**
- Using `q=80` for high quality
- `auto=format` for best format selection
- `fit=crop` for size adjustment

### **Image Sizes**
- **Hero Images**: 800x600 pixels
- **Gallery Images**: 500x300 pixels
- **Thumbnail Images**: 200x150 pixels

## 🔍 Troubleshooting

### **Problem: Images not showing**
1. Check internet connection
2. Verify image URLs are correct
3. Check network settings

### **Problem: Slow loading**
1. Check internet speed
2. Ensure caching is enabled
3. Check image sizes

### **Problem: API errors**
1. Verify API Key is correct
2. Check API limits
3. Use fallback images

## 📋 List of Used Images

### **Car Images**
- Luxury cars
- Sports cars
- Family cars
- Classic cars

### **Service Images**
- Thermal Tint
- Nano Ceramic Coating
- Paint Protection Film
- Professional Polishing

### **Branch Images**
- Branch facades
- Service centers
- Equipment used

## 🎨 Image Customization

### **Adding New Images**
```dart
// Add new image to carousel
_buildHeroCard(
  'New Title',
  'New Description',
  'https://images.unsplash.com/photo-XXXXX?w=800&auto=format&fit=crop&q=80',
),
```

### **Changing Image Sizes**
```dart
// Change image size
'https://images.unsplash.com/photo-XXXXX?w=1000&h=600&auto=format&fit=crop&q=80'
```

### **Adding Local Images**
```dart
// Use local images
Image.asset('assets/images/car_image.jpg')
```

## ✅ Usage Tips

1. **Use high-quality images** from Unsplash
2. **Test image loading** on different networks
3. **Add fallback images** in case of loading failure
4. **Use loading indicators** to improve user experience
5. **Test on different devices** to ensure compatibility

## 🔗 Useful Links

- [Unsplash API](https://unsplash.com/developers)
- [CachedNetworkImage](https://pub.dev/packages/cached_network_image)
- [Flutter Image Loading](https://docs.flutter.dev/cookbook/images/network-images)

---

**Note**: Make sure all images are compatible with usage policies and load correctly.
