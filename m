From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craftos-pc: 2.6.6 -> 2.7.3
Date: Thu, 05 Jan 2023 00:27:38 +0000
Message-ID: <208549.rc1061991384@nixpkgs.nixlore.dev>
In-Reply-To: <208549.rc1061530271@nixpkgs.nixlore.dev>
References: <208549@nixpkgs.nixlore.dev> <208549.rc1061530271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208549#discussion_r1061991384
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/craftos-pc/default.nix b/pkgs/applications/emulators/craftos-pc/default.nix
> @@ -14,29 +14,30 @@
>  }:
>  
>  let
> +  remoteRev = "2.7.2"

Fixed in latest push.
