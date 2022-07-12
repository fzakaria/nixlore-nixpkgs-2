From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `documentation.nixos.includeAllModules = true` causes infinite recursion
Date: Tue, 12 Jul 2022 12:38:25 +0000
Message-ID: <181009.c1181709436@nixpkgs.nixlore.dev>
In-Reply-To: <181009@nixpkgs.nixlore.dev>
References: <181009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181009#issuecomment-1181709436
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you need something like this https://github.com/NixOS/nixpkgs/pull/181222
