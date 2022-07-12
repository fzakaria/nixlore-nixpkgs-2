From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webex: init at 42.8.0.22907
Date: Tue, 12 Jul 2022 13:04:07 +0000
Message-ID: <181211.rc918944127@nixpkgs.nixlore.dev>
In-Reply-To: <181211.r1035769510@nixpkgs.nixlore.dev>
References: <181211@nixpkgs.nixlore.dev> <181211.r1035769510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181211#discussion_r918944127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webex/version.json b/pkgs/applications/networking/instant-messengers/webex/version.json
> @@ -0,0 +1,5 @@
> +{
> +  "version": "42.8.0.22907",
> +  "packageLocation": "https://binaries.webex.com/WebexDesktop-Ubuntu-Blue/20220712081040/Webex_ubuntu.7z",
> +  "checksum": "b83950cdcf978a3beda93de27b25b70554fc82fcf072a5a7ea858d2ce0d176ac"

I don't think we need this file. We can just update the information in the nix file.
