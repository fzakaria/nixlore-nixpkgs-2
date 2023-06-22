From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: colordiff should specify "banner=no" in /etc/colordiffrc
Date: Thu, 22 Jun 2023 09:07:19 +0000
Message-ID: <239022.c1602283804@nixpkgs.nixlore.dev>
In-Reply-To: <239022@nixpkgs.nixlore.dev>
References: <239022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239022#issuecomment-1602283804
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be changed to read the config from $out/etc/...
the user can then still configure using the user config file.
