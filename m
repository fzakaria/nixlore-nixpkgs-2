From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: init at 17.4.3
Date: Sun, 20 Mar 2022 17:10:01 +0000
Message-ID: <152113.c1073293493@nixpkgs.nixlore.dev>
In-Reply-To: <152113@nixpkgs.nixlore.dev>
References: <152113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152113#issuecomment-1073293493
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > missing a `.desktop` file. If the upstream does not provide one, one should be created using `makeDesktopItem`.
> 
> @mweinelt @davidak
> 
> [yuuyins@bc11f5e](https://github.com/yuuyins/nixpkgs/commit/bc11f5e546f742f2548df30a607ad6a63b17a33c)

I don't think `buldFHSUserEnv` consumes `desktopItems`.
