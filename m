From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `nodePackages."@bitwarden/cli"`
Date: Tue, 25 Jul 2023 15:04:27 +0000
Message-ID: <245337.c1650017363@nixpkgs.nixlore.dev>
In-Reply-To: <245337@nixpkgs.nixlore.dev>
References: <245337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245337#issuecomment-1650017363
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `pkgs.bitwarden-cli` rather than `nodePackages.bitwarden-cli`.
