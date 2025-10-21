# Keycloak Submarine Login Theme

A modern, responsive login theme for Keycloak 26.2.5 inspired by the submarine-demo.dataspot.ltd design.

## Features

- Modern two-column layout with gradient background
- Fully responsive design (mobile, tablet, desktop)
- Clean and intuitive user interface
- Support for social login providers
- Built-in error and message handling
- Remember me functionality
- Forgot password link support
- Customizable branding

## Installation

### Option 1: Docker/Container Deployment

1. Copy the `themes/submarine-theme` directory to your Keycloak themes folder:

```bash
# If using Docker, copy to the container's themes directory
docker cp themes/submarine-theme <keycloak-container>:/opt/keycloak/themes/

# Or mount it as a volume in your docker-compose.yml:
volumes:
  - ./themes/submarine-theme:/opt/keycloak/themes/submarine-theme
```

2. Restart Keycloak:

```bash
docker restart <keycloak-container>
```

### Option 2: Standalone Keycloak Installation

1. Copy the theme to your Keycloak installation:

```bash
cp -r themes/submarine-theme /path/to/keycloak/themes/
```

2. Restart Keycloak:

```bash
/path/to/keycloak/bin/kc.sh start
```

## Configuration

### Adding Your Logo

1. Place your logo image in `themes/submarine-theme/login/resources/img/`
2. Name it `1big.png` or update the reference in `login.ftl` (line 26)
3. Recommended size: 400x400px or similar square/portrait format

### Customizing Colors

Edit `themes/submarine-theme/login/resources/css/style.css`:

- **Background gradient**: Lines 12-13 (body background)
- **Left panel gradient**: Lines 36-37 (.left-side background)
- **Button colors**: Lines 120-121 (button background)
- **Accent colors**: Lines 130-131 (button hover effects)

### Customizing Links

Edit `themes/submarine-theme/login/login.ftl`:

- **Logo link**: Line 25 (currently `mailto:info@d8aspot.com`)
- **Favicon**: Line 8 (currently `https://d8aspot.com/favicon.ico`)

## Activating the Theme

### Via Keycloak Admin Console

1. Log in to the Keycloak Admin Console
2. Select your realm
3. Go to **Realm Settings** > **Themes**
4. Select "submarine-theme" from the **Login Theme** dropdown
5. Click **Save**

### Via Realm Configuration

Edit your realm JSON configuration:

```json
{
  "realm": "your-realm",
  "loginTheme": "submarine-theme"
}
```

## Configuring Social Login (Optional)

To enable the Google Login button shown in the template:

1. Go to **Identity Providers** in Keycloak Admin Console
2. Add Google as an identity provider
3. Configure OAuth credentials
4. The social login buttons will appear automatically

## Theme Structure

```
themes/submarine-theme/
└── login/
    ├── theme.properties          # Theme configuration
    ├── template.ftl              # Base template
    ├── login.ftl                 # Login page template
    └── resources/
        ├── css/
        │   └── style.css         # Stylesheet
        └── img/
            └── 1big.png          # Logo (add your own)
```

## Customization

### Adding Custom Pages

The theme currently includes the login page. To add other pages (registration, forgot password, etc.):

1. Create corresponding `.ftl` files in `themes/submarine-theme/login/`
2. Follow the same structure as `login.ftl`
3. Import the `template.ftl` macro
4. Apply consistent styling using the existing CSS

### Supported Keycloak Features

- Username/password login
- Social login providers
- Remember me
- Forgot password
- Error messages
- Success/info/warning messages
- Multi-language support (configured locales: en, de, fr, es, it, pt-BR, ja, zh-CN)

## Browser Support

- Chrome/Edge (latest)
- Firefox (latest)
- Safari (latest)
- Mobile browsers (iOS Safari, Chrome Mobile)

## Troubleshooting

### Theme not appearing in dropdown

- Ensure the theme files are in the correct directory
- Restart Keycloak
- Check Keycloak logs for errors: `/opt/keycloak/data/log/`

### Styling not applied

- Clear browser cache
- Check that `style.css` is in the correct path
- Verify `theme.properties` has the correct styles reference

### Logo not displaying

- Ensure the logo file exists at `resources/img/1big.png`
- Check file permissions
- Verify the image path in `login.ftl`

## License

This theme is provided as-is for use with Keycloak 26.2.5.

## Support

For issues or questions, please open an issue in this repository.
