From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svt-av1: enable link-time-optimization
Date: Mon, 11 Sep 2023 12:45:03 +0000
Message-ID: <228556.c1713806280@nixpkgs.nixlore.dev>
In-Reply-To: <228556@nixpkgs.nixlore.dev>
References: <228556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228556#issuecomment-1713806280
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 228556` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  19 packages marked as broken and skipped:

- arcanPackages.arcan
- arcanPackages.xarcan
- handbrake
- liquidsoap
- manim
- manim.dist
- python310Packages.moderngl-window
- python310Packages.moderngl-window.dist
- python310Packages.pyglet
- python310Packages.pyglet.dist
- python310Packages.pytmx
- python310Packages.pytmx.dist
- python311Packages.moderngl-window
- python311Packages.moderngl-window.dist
- python311Packages.pyglet
- python311Packages.pyglet.dist
- python311Packages.pytmx
- python311Packages.pytmx.dist
- rofi-screenshot

  4 packages failed to build:

- python310Packages.gradio
- python310Packages.gradio.dist
- python311Packages.gradio
- python311Packages.gradio.dist

  46 packages built:

- MIDIVisualizer
- ffmpeg-full (arcanPackages.ffmpeg ,ffmpeg_5-full)
- ffmpeg-full.bin (arcanPackages.ffmpeg.bin ,ffmpeg_5-full.bin)
- ffmpeg-full.data (arcanPackages.ffmpeg.data ,ffmpeg_5-full.data)
- ffmpeg-full.dev (arcanPackages.ffmpeg.dev ,ffmpeg_5-full.dev)
- ffmpeg-full.doc (arcanPackages.ffmpeg.doc ,ffmpeg_5-full.doc)
- ffmpeg-full.lib (arcanPackages.ffmpeg.lib ,ffmpeg_5-full.lib)
- ffmpeg-full.man (arcanPackages.ffmpeg.man ,ffmpeg_5-full.man)
- corrscope
- corrscope.dist
- ffmpeg_4-full
- ffmpeg_4-full.bin
- ffmpeg_4-full.data
- ffmpeg_4-full.dev
- ffmpeg_4-full.doc
- ffmpeg_4-full.lib
- ffmpeg_4-full.man
- ffmpeg_6-full
- ffmpeg_6-full.bin
- ffmpeg_6-full.data
- ffmpeg_6-full.dev
- ffmpeg_6-full.doc
- ffmpeg_6-full.lib
- ffmpeg_6-full.man
- jellyfin
- python310Packages.aigpy
- python310Packages.aigpy.dist
- python310Packages.gradio-client
- python310Packages.gradio-client.dist
- python310Packages.pydub
- python310Packages.pydub.dist
- python310Packages.shazamio
- python310Packages.shazamio.dist
- python311Packages.aigpy
- python311Packages.aigpy.dist
- python311Packages.gradio-client
- python311Packages.gradio-client.dist
- python311Packages.pydub
- python311Packages.pydub.dist
- python311Packages.shazamio
- python311Packages.shazamio.dist
- shaq
- shaq.dist
- svt-av1
- tidal-dl
- tidal-dl.dist
