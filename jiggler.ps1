$code = @"
using System;
using System.Runtime.InteropServices;

public class MouseLockReset {
    const uint INPUT_MOUSE = 0;
    const uint MOUSEEVENTF_MOVE = 0x0001;

    [StructLayout(LayoutKind.Sequential)]
    struct MOUSEINPUT {
        public int dx;
        public int dy;
        public uint mouseData;
        public uint dwFlags;
        public uint time;
        public IntPtr dwExtraInfo;
    }

    [StructLayout(LayoutKind.Explicit)]
    struct INPUTUNION {
        [FieldOffset(0)] public MOUSEINPUT mi;
    }

    struct INPUT {
        public uint type;
        public INPUTUNION u;
    }

    [DllImport("user32.dll", SetLastError = true)]
    static extern uint SendInput(uint nInputs, INPUT[] pInputs, int cbSize);

    public static void Nudge() {
        INPUT[] inputs = new INPUT[2];

        inputs[0].type = INPUT_MOUSE;
        inputs[0].u.mi.dx = 1;
        inputs[0].u.mi.dy = 0;
        inputs[0].u.mi.dwFlags = MOUSEEVENTF_MOVE;

        inputs[1].type = INPUT_MOUSE;
        inputs[1].u.mi.dx = -1;
        inputs[1].u.mi.dy = 0;
        inputs[1].u.mi.dwFlags = MOUSEEVENTF_MOVE;

        SendInput(2, inputs, Marshal.SizeOf(typeof(INPUT)));
    }
}
"@

Add-Type -TypeDefinition $code -Language CSharp

$IntervalSeconds = 30
Write-Host "Mouse lock-reset running every $IntervalSeconds s. Press Ctrl+C to stop..." -ForegroundColor Green

while ($true) {
    Start-Sleep -Seconds $IntervalSeconds
    [MouseLockReset]::Nudge()
	Write-Host ("[" + [DateTime]::Now.ToString("HH:MM::ss") + "] jiggling mouse...")
}