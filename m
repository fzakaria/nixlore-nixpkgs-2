From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add dataFolder option to vaultwarden service
Date: Sat, 19 Feb 2022 13:50:40 +0000
Message-ID: <159973.c1046022712@nixpkgs.nixlore.dev>
In-Reply-To: <159973@nixpkgs.nixlore.dev>
References: <159973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159973#issuecomment-1046022712
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I suspect that path is still somewhere else hardcoded for file creation.
> 
> @pinpox any guesses on that?

I could not find it. I checked the vw module, the vw .nix file... I downloaded the vw source and grepped it... no idea where that file creation happens.
