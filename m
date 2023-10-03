From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sddm: enable Wayland support
Date: Tue, 03 Oct 2023 11:25:55 +0000
Message-ID: <242009.c1744765385@nixpkgs.nixlore.dev>
In-Reply-To: <242009@nixpkgs.nixlore.dev>
References: <242009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242009#issuecomment-1744765385
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Yes, that one is applied (and I verified that the correct SDDM is put into my `environment.systemPackages`).
> 
> That's weird. Do you have `InputMethod` set at all right now?

Right now, yes, it's empty because I set it that way so that SDDM works. On the broken configuration there is no InputMethod entry in sddm.conf.
