From: "Dridus" <Dridus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autogen: fix patchelf invocation to remove generic build path from rpath
Date: Wed, 14 Apr 2021 15:20:17 +0000
Message-ID: <106758.c819602255@nixpkgs.nixlore.dev>
In-Reply-To: <106758@nixpkgs.nixlore.dev>
References: <106758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106758#issuecomment-819602255
X-GitHub-Login: Dridus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. this resolved an issue I had with cross compiling to armv7 on a WSL+Debian+Nix build platform
