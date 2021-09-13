From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web,desktop}: 1.8.2 -> 1.8.4
Date: Mon, 13 Sep 2021 12:26:09 +0000
Message-ID: <137645.rc707284203@nixpkgs.nixlore.dev>
In-Reply-To: <137645.patch.c81983ec9f22@nixpkgs.nixlore.dev>
References: <137645@nixpkgs.nixlore.dev> <137645.patch.c81983ec9f22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137645#discussion_r707284203
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop-package.json b/pkgs/applications/networking/instant-messengers/element/element-desktop-package.json
> @@ -2,7 +2,7 @@
>    "name": "element-desktop",
>    "productName": "Element",
>    "main": "lib/electron-main.js",
> -  "version": "1.8.2",
> +  "version": "1.8.4",

It's fairly weird that nothing else in here has changed. Investigating.
