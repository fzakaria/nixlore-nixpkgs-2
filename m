From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell with xonsh
Date: Wed, 24 Mar 2021 18:22:37 +0000
Message-ID: <117057.c806055192@nixpkgs.nixlore.dev>
In-Reply-To: <117057@nixpkgs.nixlore.dev>
References: <117057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117057#issuecomment-806055192
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot check :checkhealt because whole instance of terminal crashes with some xonsh python error.
Running `nix-shell -p ... --run 'xonsh -DTERM=xterm-kitty'` doesn't help.
