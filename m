From: "hazel-ocean" <hazel-ocean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: crash loop on start inside vmware guest
Date: Mon, 18 Oct 2021 01:36:47 +0000
Message-ID: <140513.c945274883@nixpkgs.nixlore.dev>
In-Reply-To: <140513@nixpkgs.nixlore.dev>
References: <140513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140513#issuecomment-945274883
X-GitHub-Login: hazel-ocean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can you help me understand what next steps I can take?
> 
> It will be great if you can help me reproduce the issue repeatly. Also you can try applying the above patches to nixpkgs and build your system with that and see if the issue is still there.

Absolutely I can try applying these patches. This isn't something I have done before, so I'm not sure how to accomplish it. If there's a resource you can share of applying a patch I can probably figure out how to apply the ones you've linked. I'm guessing there's a way to via an overlay or similar?

I also keep my Nix config here in case it's helpful:
- https://github.com/davidarmstronglewis/nix-config/tree/main/system/vmware
