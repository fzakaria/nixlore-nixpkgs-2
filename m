From: "codygman" <codygman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nixos-rebuild fails with memory allocation for gzip -d
Date: Wed, 26 May 2021 01:35:06 +0000
Message-ID: <124215.c848390989@nixpkgs.nixlore.dev>
In-Reply-To: <124215@nixpkgs.nixlore.dev>
References: <124215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124215#issuecomment-848390989
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An even easier workaround is to just roll back your NixOS version to one without broken nix-daemon.
> 
> Even temporarily is enough: `sudo /nix/var/nix/profiles/system-version-before-update/bin/switch-to-configuration test`

I had already deleted mine since on my other machine there where no problems 😆
