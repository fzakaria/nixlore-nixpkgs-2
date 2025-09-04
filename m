From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Thu, 04 Sep 2025 13:59:16 +0000
Message-ID: <259641.c3253872624@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-3253872624
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm pretty sure you can remove certain apps already, some are needed for the desktop to work through.
> 
> So I just checked and indeed there is a `environment.cosmic.excludePackages` option, but only for Unstable NixOS. Which is fine, since I can wait until 25.11 becomes stable. I guess I was more leaning more towards configuring system settings and application settings, but I guess some of that could be more in the realm of Home Manager options.

I suspect cosmic-manager will be more usable once COSMIC has it's first stable release and @HeitorAugustoLN has more time with it as he is part of the COSMIC team handling the packaging and updates.
