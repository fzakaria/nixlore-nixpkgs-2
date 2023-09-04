From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] burpsuite: 2023.7.2 -> 2023.10.2.4, add Professional Edition
Date: Mon, 04 Sep 2023 13:59:51 +0000
Message-ID: <251397.c1705323249@nixpkgs.nixlore.dev>
In-Reply-To: <251397@nixpkgs.nixlore.dev>
References: <251397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251397#issuecomment-1705323249
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Arcayr I believe that [Playwright](https://playwright.dev/) has some kind of embedded browser to be used as well and is packaged in Nixpkgs but I'm pretty sure it's not the same case as Burpsuite (it's not an embeded browser inside a .jar) https://github.com/NixOS/nixpkgs/blob/e87fc0b4720d15a847137e5e4665c55309eaddff/pkgs/development/web/playwright/driver.nix#L102

But, it might be helpful to give some ideas maybe.
