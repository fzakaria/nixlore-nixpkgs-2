From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngrok: 2.3.40 -> 3.0.4
Date: Mon, 13 Jun 2022 20:32:30 +0000
Message-ID: <168505.rc896110168@nixpkgs.nixlore.dev>
In-Reply-To: <168505@nixpkgs.nixlore.dev>
References: <168505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168505#discussion_r896110168
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ngrok-3/update.sh b/pkgs/tools/networking/ngrok-3/update.sh
> @@ -10,7 +10,7 @@ get_download_info() {
>           https://update.equinox.io/check \
>           'Accept:application/json; q=1; version=1; charset=utf-8' \
>           'Content-Type:application/json; charset=utf-8' \
> -         app_id=app_goVRodbMVm \
> +         app_id=app_c3U4eZcDbjV \

This file holds a reference to `ngrok-2` at the bottom.
