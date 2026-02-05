# Assets Folder

## Images Directory Structure

This folder should contain product and shop images for the ApniDukan app.

### Required Images (Placeholders)

#### Shop Images:
- `shop1.jpg` - Shop image 1
- `shop2.jpg` - Shop image 2
- `shop3.jpg` - Shop image 3

#### Product Images:
- `atta.jpg` - Wheat flour
- `rice.jpg` - Rice
- `dal.jpg` - Lentils
- `sugar.jpg` - Sugar
- `oil.jpg` - Cooking oil
- `tea.jpg` - Tea powder

#### Other:
- `placeholder.jpg` - Generic placeholder image

### Usage

Images are referenced in `lib/utils/dummy_data.dart`. Update paths if you use different filenames.

### Image Guidelines

**Recommended Specifications:**
- **Format**: JPG or PNG
- **Shop Images**: 500x500px minimum
- **Product Images**: 400x400px minimum
- **Size**: Keep under 500KB per image for performance

**Optimization Tips:**
- Use compressed images for better app performance
- Consider using WebP format for smaller file sizes
- Keep aspect ratio square (1:1) for best results

### Adding New Images

1. Add image files to this directory
2. Update references in `dummy_data.dart`
3. Run `flutter pub get` if needed
4. Restart the app to see changes

---

**Note**: Currently using error handlers to show placeholder icons when images are not found. This is intentional for development/demo purposes.
