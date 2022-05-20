From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gollum: 5.2.1 -> 5.2.3
Date: Fri, 20 May 2022 23:36:36 +0000
Message-ID: <171053.rc878596447@nixpkgs.nixlore.dev>
In-Reply-To: <171053.patch.a55fa179ab9c@nixpkgs.nixlore.dev>
References: <171053@nixpkgs.nixlore.dev> <171053.patch.a55fa179ab9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171053#discussion_r878596447
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gollum/gemset.nix b/pkgs/applications/misc/gollum/gemset.nix
> @@ -4,10 +4,10 @@
>      platforms = [];
>      source = {
>        remotes = ["https://rubygems.org"];
> -      sha256 = "0k3lijm4dmiz977bfmpclk5glj5jwv7bidamwwwywm60ywb0n4n4";

I just rerun your update script (which is very nice to have btw) and I'm getting some more recent versions of the Gems. Could you run it one more time?
