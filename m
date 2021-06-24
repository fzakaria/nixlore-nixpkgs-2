From: "shpinog" <shpinog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dota 2 no longer works on NixOS after nemestice update
Date: Thu, 24 Jun 2021 22:25:59 +0000
Message-ID: <128021.c867993397@nixpkgs.nixlore.dev>
In-Reply-To: <128021@nixpkgs.nixlore.dev>
References: <128021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128021#issuecomment-867993397
X-GitHub-Login: shpinog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was about to say the libcairo thing is probably a red herring, other distros _can_ launch the game with their native runtime even with the missing library. And since it "works on linux" that unfortunately usually means we'll somehow have to figure out why and fix this ourselves confused

I copied cairo to the directory indicated by the error, the error disappeared, but the game still hangs on the logo.
