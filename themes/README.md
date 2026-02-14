# Oh-My-Posh Themes

This directory contains the custom Oh-My-Posh themes used by Pretty Shell.

## Themes

### almeida-bash.omp.json
Theme optimized for Bash/Ubuntu/WSL environments.

**Features:**
- Python/Conda environment indicator with icon
- Username with heart symbol
- Current directory path
- Git branch with stash count and upstream info
- Optional PnP PowerShell environment indicators (right-aligned)

**Color Palette:**
- Sky Blue (#5CA8BB) - Python/Conda
- Plum (#9A348E) - Username
- Blush (#DA627D) - Path
- Salmon (#FCA17D) - Git info

### almeida-powershell.omp.json
Theme optimized for Windows PowerShell with simpler design for faster rendering.

**Features:**
- Conda environment indicator
- Username with heart symbol
- Current directory path
- Git branch (simplified, no fetch_status for performance)

**Color Palette:**
- Cyan (#11A8CD) - Conda environment
- Magenta (#BC3FBC) - Username
- Light Magenta (#D670D6) - Path
- Salmon (#FCA17D) - Git info

## Installation

These themes are automatically installed by the setup scripts:

**Linux/WSL:**
```bash
/usr/local/share/omp-templates/almeida.omp.json
```

**Windows:**
```powershell
%USERPROFILE%\.config\omp\almeida.omp.json
```

## Customization

To customize a theme:

1. Copy the theme file to your local installation location
2. Edit the JSON file with your preferred colors, segments, or layout
3. Restart your shell to see the changes

### Common Customizations

**Change colors:**
Edit the `palette` section:
```json
"palette": {
  "my_color": "#FF0000"
}
```

**Add new segment:**
Add to the `segments` array in a block:
```json
{
  "type": "time",
  "style": "powerline",
  "foreground": "#FFFFFF",
  "background": "#000000",
  "template": " {{ .CurrentDate | date .Format }} "
}
```

**Reorder segments:**
Simply reorder the objects in the `segments` array.

## Learn More

- [Oh-My-Posh Documentation](https://ohmyposh.dev/docs)
- [Theme Configuration](https://ohmyposh.dev/docs/configuration/overview)
- [Segment Reference](https://ohmyposh.dev/docs/segments/overview)
