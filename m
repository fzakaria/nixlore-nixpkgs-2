From: "kittywitch" <kittywitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: add requests required for fonts component
Date: Sun, 16 Oct 2022 23:46:35 +0000
Message-ID: <196326.rc996527101@nixpkgs.nixlore.dev>
In-Reply-To: <196326.rc996526632@nixpkgs.nixlore.dev>
References: <196326@nixpkgs.nixlore.dev> <196326.rc996526632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196326#discussion_r996527101
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/esphome/default.nix b/pkgs/tools/misc/esphome/default.nix
> @@ -59,6 +59,7 @@ with python.pkgs; buildPythonApplication rec {
>      tzdata
>      tzlocal
>      voluptuous
> +    requests

My apologies, I have alphabetized it.
