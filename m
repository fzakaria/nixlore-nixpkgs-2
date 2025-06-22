From: "sash-a" <sash-a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: distrobox: Using the GPU inside the container with `--nvidia` does not work
Date: Sun, 22 Jun 2025 12:49:55 +0000
Message-ID: <241316.c2994197993@nixpkgs.nixlore.dev>
In-Reply-To: <241316@nixpkgs.nixlore.dev>
References: <241316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241316#issuecomment-2994197993
X-GitHub-Login: sash-a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ereslibre do you have any idea of a quick fix for this? Would older versions of docker/distrobox/nixos likely work? Or do you think this requires editing the nixpkg?

I tried distrobox pre 1.5.0 as this is where the `--nvidia` tag was introduced, but got similar errors
