From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] identity: init at 0.5.0
Date: Sat, 25 Mar 2023 22:08:38 +0000
Message-ID: <223048.r1357908609@nixpkgs.nixlore.dev>
In-Reply-To: <223048@nixpkgs.nixlore.dev>
References: <223048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223048#pullrequestreview-1357908609
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You can automate the updates of the package with `nix-update-script` so r-ryantm will send the bump PR for you.

Example: https://github.com/NixOS/nixpkgs/blob/1a173c89426ab705aac55872740362bc1a0b6cfd/pkgs/games/cbonsai/default.nix#L20
