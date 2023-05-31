From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: 0.9.17 -> 0.9.18
Date: Wed, 31 May 2023 17:15:11 +0000
Message-ID: <234810.c1570611458@nixpkgs.nixlore.dev>
In-Reply-To: <234810@nixpkgs.nixlore.dev>
References: <234810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234810#issuecomment-1570611458
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cava is here: https://github.com/NixOS/nixpkgs/blob/bc04cd1b3db4e19358e6b10b9dce6dad37c6d818/pkgs/applications/audio/cava/default.nix
> 
> But the waybar module is using cava v0.8.4 from the https://github.com/LukashonakV/cava fork that built as a shared library. https://github.com/Alexays/Waybar/blob/master/subprojects/cava.wrap

Addressed in https://github.com/NixOS/nixpkgs/commit/4492a5f972ca5d5552caa7d99141290b3d889f07
