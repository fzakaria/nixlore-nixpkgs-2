From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x11docker: 7.1.1 -> 7.1.3
Date: Sun, 13 Mar 2022 06:19:44 +0000
Message-ID: <163948.c1066035814@nixpkgs.nixlore.dev>
In-Reply-To: <163948@nixpkgs.nixlore.dev>
References: <163948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163948#issuecomment-1066035814
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change look good to me

## [7.1.3](https://github.com/mviereck/x11docker/releases/tag/v7.1.3) - 2022-03-02
### Fixed
 - `-g, --gpu`: Fix parsing for `-g`(no optional argument).
 - `--backend=proot`: fix `--interactive`.

## [7.1.2](https://github.com/mviereck/x11docker/releases/tag/v7.1.2) - 2022-03-01
### Fixed
 - `--share`: Mount Docker volumes (regression fix).
