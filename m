From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add bootstrap tools for aarch64-darwin and add to supportedSystems
Date: Fri, 21 May 2021 08:48:55 +0000
Message-ID: <123557.c845790190@nixpkgs.nixlore.dev>
In-Reply-To: <123557@nixpkgs.nixlore.dev>
References: <123557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123557#issuecomment-845790190
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Agreed. My main concern is if we have "Apple M1 Support" in the release notes, I would just like for that platform to be usable. Higher tier support can come later when other pieces are in place.
> 
> 
> 
> > But I would like to mention that `x86_64-darwin` was in a limbo state for a long time due to ofborg's lack of build capacity and stagnating contributions for that platform. Also the very real concern about people not having hardware to support a platform (especially for apple, which is expensive, and other issues).
> 
> Yes, that was no good. I should have asked much sooner for the foundation to fund it. I've also started the process to request an additional x86_64-darwin machine and 2x aarch64-darwin machines for ofborg.
> 
> > Also, shoutout to @stephank for doing 100+ darwin fixes for ZHF partying_face
> 
>   yes, thank you!

Could we reassign 2 aarch64-darwin machines from hydra to ofborg? If that makes it quicker than buying new hardware and wiring it up.
