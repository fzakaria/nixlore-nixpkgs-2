From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discord: fix updater script
Date: Fri, 18 Feb 2022 20:19:05 +0000
Message-ID: <128633.c1045127698@nixpkgs.nixlore.dev>
In-Reply-To: <128633@nixpkgs.nixlore.dev>
References: <128633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128633#issuecomment-1045127698
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So um how do we run the script now that it is deleted?

`nix-shell maintainers/scripts/update.nix --argstr package discord`
