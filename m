From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: 0.4.0 -> 0.5.2
Date: Wed, 18 Nov 2020 15:45:31 +0000
Message-ID: <103472.c729766521@nixpkgs.nixlore.dev>
In-Reply-To: <103472@nixpkgs.nixlore.dev>
References: <103472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103472#issuecomment-729766521
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built on macOS. I don't have a aerc config but also getting @wizeman's error.
```
[nix-shell:~/.../nixpkgs-review/pr-103472-1]$ ./results/aerc/bin/aerc 
Failed to load config: Can't find template "quoted_reply" in any of [/usr/local/share/aerc/templates/] 
```
Result of `nixpkgs-review pr 103472` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- aerc
