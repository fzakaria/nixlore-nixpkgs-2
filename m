From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] obs-studio-plugins: normalized names and folders
Date: Fri, 22 Jul 2022 00:07:47 +0000
Message-ID: <182401.r1047253801@nixpkgs.nixlore.dev>
In-Reply-To: <182401@nixpkgs.nixlore.dev>
References: <182401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182401#pullrequestreview-1047253801
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR, looks good to me but one target failed to build:

Result of `nixpkgs-review pr 182401` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- obs-studio-plugins.ndi

  8 packages built:

- obs-studio-plugins.gstreamer
- obs-studio-plugins.looking-glass
- obs-studio-plugins.move-transition
- obs-studio-plugins.multi-rtmp
- obs-studio-plugins.nvfbc
- obs-studio-plugins.pipewire-audio-capture
- obs-studio-plugins.vkcapture
- obs-studio-plugins.websocket
