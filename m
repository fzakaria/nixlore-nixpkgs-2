From: "fkautz" <fkautz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pidgin: now builds and runs on osx
Date: Wed, 01 Jul 2020 08:34:07 +0000
Message-ID: <91882.c652277243@nixpkgs.nixlore.dev>
In-Reply-To: <91882@nixpkgs.nixlore.dev>
References: <91882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91882#issuecomment-652277243
X-GitHub-Login: fkautz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 what command did you use to reproduce this? I'm very new here so still trying to navigate the tooling. :)

I was just using `nix-build -A pidgin` and `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`

And would this be the appropriate PR to fix that problem or should I open a new PR?
