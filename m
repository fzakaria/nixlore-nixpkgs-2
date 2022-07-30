From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdiskmark: init at 2.3.0
Date: Sat, 30 Jul 2022 19:23:55 +0000
Message-ID: <181605.c1200280946@nixpkgs.nixlore.dev>
In-Reply-To: <181605@nixpkgs.nixlore.dev>
References: <181605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181605#issuecomment-1200280946
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> did you add kdiskmark to environment.systemPackages in /etc/configuration.nix or did you try in a nix-shell ?

i just started it from the nixpkgs-review shell

when i install it with nix-env, i still get the error

`[nix-shell:~/.cache/nixpkgs-review/pr-181605-1/nixpkgs]$ nix-env -f . -iA kdiskmark`
