From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gdk-pixbuf: multiple module files
Date: Wed, 25 May 2022 18:58:36 +0000
Message-ID: <153275.rc882016579@nixpkgs.nixlore.dev>
In-Reply-To: <153275.patch.0b5b13b36df4@nixpkgs.nixlore.dev>
References: <153275@nixpkgs.nixlore.dev> <153275.patch.0b5b13b36df4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153275#discussion_r882016579
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -621,6 +621,17 @@ In addition to numerous new and upgraded packages, this release has the followin
>    To import that data after to the upgrade, run
>    `sudo -u epgstation epgstation run v1migrate /tmp/epgstation.bak`
>  
> +- How `gdk-pixbuf` modules are set has changed.

22.05 has already been branched off so this needs to go to 22.11 release notes.
