From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansicolors: init at 1.0.2
Date: Fri, 07 Jun 2024 16:59:04 +0000
Message-ID: <244830.c2155204864@nixpkgs.nixlore.dev>
In-Reply-To: <244830@nixpkgs.nixlore.dev>
References: <244830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244830#issuecomment-2155204864
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 244830` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- lua51Packages.luaprompt
- luaPackages.luaprompt (lua52Packages.luaprompt)
- lua53Packages.luaprompt
- lua54Packages.luaprompt
- luajitPackages.luaprompt

  5 packages built:

- lua51Packages.ansicolors
- luaPackages.ansicolors (lua52Packages.ansicolors)
- lua53Packages.ansicolors
- lua54Packages.ansicolors
- luajitPackages.ansicolors
