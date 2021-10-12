From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kopia: 0.8.4 -> 0.9.0
Date: Tue, 12 Oct 2021 19:09:38 +0000
Message-ID: <141326.rc727417655@nixpkgs.nixlore.dev>
In-Reply-To: <141326.rc727391545@nixpkgs.nixlore.dev>
References: <141326@nixpkgs.nixlore.dev> <141326.rc727391545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141326#discussion_r727417655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -428,3 +428,5 @@ In addition to numerous new and upgraded packages, this release has the followin
>    directories, thus increasing the purity of the build.
>  
>  - Three new options, [xdg.mime.addedAssociations](#opt-xdg.mime.addedAssociations), [xdg.mime.defaultApplications](#opt-xdg.mime.defaultApplications), and [xdg.mime.removedAssociations](#opt-xdg.mime.removedAssociations) have been added to the [xdg.mime](#opt-xdg.mime.enable) module to allow the configuration of `/etc/xdg/mimeapps.list`.
> +
> +- Kopia was upgraded from 0.8.x to 0.9.x. Please read the [upstream release notes](https://github.com/kopia/kopia/releases/tag/v0.9.0) for changes and upgrade instructions.

I don't know to be honest, I just wanted to know if that note is useful for anyone and does not only clutter the changelog.
