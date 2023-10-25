From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Wed, 25 Oct 2023 20:05:38 +0000
Message-ID: <255998.c1779973694@nixpkgs.nixlore.dev>
In-Reply-To: <255998@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#issuecomment-1779973694
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TIL `libtensorflow` is just an alias for `python3Packages.tensorflow.libtensorflow`: https://github.com/NixOS/nixpkgs/blob/b3ddf9649fdac7db15aeea95cb3114c13594d265/pkgs/top-level/all-packages.nix#L3979. I guess that makes sense
