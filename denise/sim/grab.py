"""python3 sim/grab.py out.jpg [frames] [device]: save the last of <frames> pictures from the USB frame grabber.
The grabber sends JPEG frames that avfoundation passes on as raw yuyv422, so ffmpeg's own output is garbage."""
import os, subprocess, sys, tempfile

out = sys.argv[1]
frames = sys.argv[2] if len(sys.argv) > 2 else '12'
dev = sys.argv[3] if len(sys.argv) > 3 else 'USB Video'
SIZE = 1920 * 1080 * 2
with tempfile.TemporaryDirectory() as d:
    raw = os.path.join(d, 'raw')
    subprocess.run(['ffmpeg', '-hide_banner', '-loglevel', 'error', '-f', 'avfoundation', '-framerate', '5',
                    '-pixel_format', 'yuyv422', '-video_size', '1920x1080', '-i', dev, '-frames:v', frames,
                    '-f', 'rawvideo', raw], stdin=subprocess.DEVNULL, timeout=30 + int(frames), check=True)
    b = open(raw, 'rb').read()
j = b[-SIZE:]
end = j.rfind(b'\xff\xd9')
assert len(b) >= SIZE and j[:3] == b'\xff\xd8\xff' and end > 0, 'no JPEG frame'
open(out, 'wb').write(j[:end + 2])
