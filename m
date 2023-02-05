From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 29.0.0 -> 29.0.1
Date: Sun, 05 Feb 2023 10:26:53 +0000
Message-ID: <214500.c1417365141@nixpkgs.nixlore.dev>
In-Reply-To: <214500@nixpkgs.nixlore.dev>
References: <214500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214500#issuecomment-1417365141
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick test looks good here. 29.0.2 is out with a hotfix so may want to move directly to that one.

Result of `nixpkgs-review pr 214500` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- obs-studio-plugins.obs-hyperion

  14 packages built:

- obs-studio
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-nvfbc
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.wlrobs
