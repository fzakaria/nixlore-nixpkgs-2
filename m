From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio: Add builtin support for browser source
Date: Fri, 02 Oct 2020 13:47:12 +0000
Message-ID: <99284.c702743779@nixpkgs.nixlore.dev>
In-Reply-To: <99284@nixpkgs.nixlore.dev>
References: <99284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99284#issuecomment-702743779
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Munksgaard I would assume you would need to remove https://github.com/NixOS/nixpkgs/blob/84cf00f98031e93f389f1eb93c4a7374a33cc0a9/pkgs/top-level/all-packages.nix#L21026 and https://github.com/NixOS/nixpkgs/blob/84cf00f98031e93f389f1eb93c4a7374a33cc0a9/pkgs/applications/video/obs-studio/linuxbrowser.nix
