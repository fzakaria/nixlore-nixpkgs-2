From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gum: init at 0.1.0
Date: Sat, 30 Jul 2022 00:45:22 +0000
Message-ID: <183396.c1200051768@nixpkgs.nixlore.dev>
In-Reply-To: <183396@nixpkgs.nixlore.dev>
References: <183396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183396#issuecomment-1200051768
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that makes sense.

Go 1.17.10 is [green on Hydra](https://hydra.nixos.org/build/184715337) for 22.05 -- can you run `[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here` and paste the output here?
