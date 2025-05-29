From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling `fprintd` prevents authentication with password in graphical applications
Date: Thu, 29 May 2025 20:22:45 +0000
Message-ID: <171136.c2920492105@nixpkgs.nixlore.dev>
In-Reply-To: <171136@nixpkgs.nixlore.dev>
References: <171136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171136#issuecomment-2920492105
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My current workaround for sddm:
> 
> https://github.com/pbzweihander/nixos-config/blob/583dd6d5e440fa3546cf4f8b3057ba3bc16c164c/machines/juutilainen/default.nix#L45-L58
> 
> Sorry for my horrible nix code. I'm new to nix lang.

@pbzweihander if I understand right you completely disable fprint for sddm?
