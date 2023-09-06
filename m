From: "Alxandr" <Alxandr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GRUB install fails with aarch64-efi target
Date: Wed, 06 Sep 2023 20:25:53 +0000
Message-ID: <222491.c1709054276@nixpkgs.nixlore.dev>
In-Reply-To: <222491@nixpkgs.nixlore.dev>
References: <222491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222491#issuecomment-1709054276
X-GitHub-Login: Alxandr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same issue even with `nodev` - and I'm not able to figure out how to solve this. I'm new to nixos, trying to set up my first server, and this is turning out to be a wall I'm not sure how to overcome. I've uploaded my config here: https://github.com/Alxandr/dbost-server/blob/main/configuration.nix. 

The error I'm getting is:

```
Died at /nix/store/an9ngv2vg95bdcy0ifsxlbkasprm4dcw-install-grub.pl line 586.
```

I'd be very appreciative if someone could point out how I can solve this.
