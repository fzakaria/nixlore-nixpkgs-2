From: "johanno" <johanno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UE5 (Unreal Engine 5 Game Engine)
Date: Mon, 09 Sep 2024 21:36:48 +0000
Message-ID: <124963.c2339198255@nixpkgs.nixlore.dev>
In-Reply-To: <124963@nixpkgs.nixlore.dev>
References: <124963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124963#issuecomment-2339198255
X-GitHub-Login: johanno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe instead packaging something like [Epic Asset Manager](https://github.com/AchetaGames/Epic-Asset-Manager) would be better. I heard the dev mention that with the new binary releases, they were planning on implementing direct downloads and version management in the app
> 
> Did this end up being the case? Is anyone successfully using UE5 on NixOS beyond just seeing if they can?

I mean I am just looking here for the exact same reason. However I managed to get UE5 running using Lutris on Debian once. So I think this would be a (bad performing) backup plan. It crashes sometimes and is a bit laggy, but overall usable with proton.

EDIT:
I did not manage to get UE_5.4.4 running. The most I managed before crashing was loading a project, but it crashes when it is almost done loading.

I am back to compile from sources, since running the binaries in nixos does not work for what ever reason.
