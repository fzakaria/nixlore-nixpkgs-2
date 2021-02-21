From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pianoteq.{stage-trial,standard-trial,stage-6,stage-7}: init at 7.3.0
Date: Sun, 21 Feb 2021 18:05:48 +0000
Message-ID: <91254.rc579842983@nixpkgs.nixlore.dev>
In-Reply-To: <91254.rc572471857@nixpkgs.nixlore.dev>
References: <91254@nixpkgs.nixlore.dev> <91254.rc572471857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91254#discussion_r579842983
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pianoteq/default.nix b/pkgs/applications/audio/pianoteq/default.nix
> @@ -0,0 +1,146 @@
> +{ pkgs ? (import <nixpkgs> {}) }:
> +with pkgs;

Done in e520318a0050cb0c8ecee9b04009f38082a9b0c6 , thanks
