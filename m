From: "kimat" <kimat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentoonz: Init at 1.4.0
Date: Fri, 22 May 2020 11:03:38 +0000
Message-ID: <88591.c632633832@nixpkgs.nixlore.dev>
In-Reply-To: <88591@nixpkgs.nixlore.dev>
References: <88591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88591#issuecomment-632633832
X-GitHub-Login: kimat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I verified that:
- `nixpkgs-review pr 88591` works
- `[nix-shell:~/.cache/nixpkgs-review/pr-88591]$ results/opentoonz/bin/opentoonz -help` works
- application itself works
