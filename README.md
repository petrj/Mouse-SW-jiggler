# Mouse SW jiggler

A lightweight Windows PowerShell utility that periodically moves the mouse one pixel to the right and back again. This helps prevent Windows from detecting an idle session and can keep applications or remote sessions from locking or switching to an inactive state.

## Requirements

- Windows, or Linux with `pwsh` (PowerShell 7) and `xdotool` (X11) or `ydotool` (Wayland)
- PowerShell (Windows PowerShell or `pwsh`)
- Permission to run local PowerShell scripts

## Usage

For the easiest way to start the utility, double-click `start-jiggler.bat`.

On Linux run `./start-jiggler.sh`.

Alternatively, open PowerShell and run the script directly:

```powershell
.\jiggler.ps1
```

The script displays a status message when it starts and every 30 seconds thereafter. Press `Ctrl+C` to stop it.

## Configuration

To change how often the mouse is moved, edit the following line in `jiggler.ps1`:

```powershell
$IntervalSeconds = 30
```

Set `IntervalSeconds` to the desired delay in seconds.

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE).
