From: "ylh" <ylh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: fix 0.23.8 on darwin
Date: Fri, 22 Jul 2022 17:37:46 +0000
Message-ID: <182299.c1192797327@nixpkgs.nixlore.dev>
In-Reply-To: <182299@nixpkgs.nixlore.dev>
References: <182299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182299#issuecomment-1192797327
X-GitHub-Login: ylh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`targetPlatform` seems to be appropriate going by https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/xcbuild/wrapper.nix
