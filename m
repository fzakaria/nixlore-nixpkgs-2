From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vieb: 4.5.1 -> 5.0.0
Date: Wed, 26 May 2021 15:07:43 +0000
Message-ID: <124503.rc639819975@nixpkgs.nixlore.dev>
In-Reply-To: <124503.patch.3e9365aefb8a@nixpkgs.nixlore.dev>
References: <124503@nixpkgs.nixlore.dev> <124503.patch.3e9365aefb8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124503#discussion_r639819975
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vieb/package.json b/pkgs/applications/networking/browsers/vieb/package.json
> @@ -28,15 +30,18 @@
>    "license": "GPL-3.0-or-later",
>    "devDependencies": {
>      "archiver": "5.3.0",
> -    "electron": "12.0.5",
> +    "electron": "13.0.1",

I guess it's time to upgrade electron again.
