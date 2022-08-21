From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.torchvision: `UserWarning: Failed to load image Python extension: .../image.so`
Date: Sun, 21 Aug 2022 17:29:26 +0000
Message-ID: <162286.c1221588704@nixpkgs.nixlore.dev>
In-Reply-To: <162286@nixpkgs.nixlore.dev>
References: <162286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162286#issuecomment-1221588704
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pimiento Are you using torchvision installed via Nix? Your error message doesn't include `image.py` in a /nix/store path...
