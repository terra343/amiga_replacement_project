"""python3 sim/grab.py out.jpg [frames] [device]: save the last of <frames> pictures from the USB frame grabber.
The grabber sometimes sends JPEG frames that avfoundation passes on as raw yuyv422 (ffmpeg's own output is garbage
then) and sometimes really raw ones; both are handled."""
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
assert len(b) >= SIZE, 'no frame'
j = b[-SIZE:]
if j[:3] == b'\xff\xd8\xff':
    open(out, 'wb').write(j[:j.rfind(b'\xff\xd9') + 2])
else:
    subprocess.run(['ffmpeg', '-hide_banner', '-loglevel', 'error', '-y', '-f', 'rawvideo', '-pixel_format', 'yuyv422',
                    '-video_size', '1920x1080', '-i', '-', '-q:v', '2', '-frames:v', '1', out], input=j, check=True)
