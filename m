From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Sun, 08 Jan 2023 14:22:41 +0000
Message-ID: <204198.c1374848369@nixpkgs.nixlore.dev>
In-Reply-To: <204198@nixpkgs.nixlore.dev>
References: <204198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198#issuecomment-1374848369
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also please note that the new ffmpeg derivation is based on the ffmpeg-full derivation: https://github.com/NixOS/nixpkgs/blob/356f88f80143ac3465b159a0db39ad38ea31abe7/pkgs/development/libraries/ffmpeg-full/default.nix

I've cleaned it up a lot but I don't plan on cleaning up everything till perfection; especially not in this PR.
