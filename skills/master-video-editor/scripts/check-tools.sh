#!/bin/bash
# Check the master video editor tool stack. Prints one line per tool.
echo "FFmpeg: $(ffmpeg -version 2>/dev/null | head -1 || echo MISSING)"
echo "Node: $(node --version 2>/dev/null || echo MISSING)"
cd ~/workspace/video-tools 2>/dev/null || { echo "video-tools folder MISSING"; exit 1; }
for pkg in remotion @remotion/cli three gsap hyperframes react; do
  v=$(node -e "try{console.log(require('./node_modules/$pkg/package.json').version)}catch(e){console.log('MISSING')}" 2>/dev/null)
  echo "$pkg: $v"
done
.venv/bin/python -c "import faster_whisper; print('Whisper (faster-whisper):', faster_whisper.__version__)" 2>/dev/null || echo "Whisper (faster-whisper): MISSING"
echo "Piper: $(.venv/bin/piper --version 2>/dev/null || .venv/bin/python -c 'import piper; print("installed")' 2>/dev/null || echo MISSING)"
echo "Auto-Editor: $(.venv/bin/auto-editor --version 2>/dev/null || echo MISSING)"
