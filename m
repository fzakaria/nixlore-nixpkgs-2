From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: wrap pipewire-pulse with pulseaudio
Date: Sun, 15 May 2022 16:07:43 +0000
Message-ID: <165125.c1126970997@nixpkgs.nixlore.dev>
In-Reply-To: <165125@nixpkgs.nixlore.dev>
References: <165125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165125#issuecomment-1126970997
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just opened #173160 with the suggestion to just add `pkgs.pulseaudio` to the pipewire-pulse user unit path. If everyone agrees that should be the way forward, it can supersede this PR (but I'm not invested in any one solution, I just noticed no one had PR'd that yet and it would be nice to get something in)
