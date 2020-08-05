From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreoffice: Templates for LibreOffice Impress
Date: Wed, 05 Aug 2020 20:29:16 +0000
Message-ID: <94753.rc465985036@nixpkgs.nixlore.dev>
In-Reply-To: <94753.rc465982167@nixpkgs.nixlore.dev>
References: <94753@nixpkgs.nixlore.dev> <94753.rc465982167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94753#discussion_r465985036
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/wrapper.nix b/pkgs/applications/office/libreoffice/wrapper.nix
> @@ -1,4 +1,4 @@
> -{ libreoffice, runCommand, dbus, bash }:
> +{ libreoffice, runCommand, dbus, bash, plugins }:

@symphorien 
I know. This is still a draft. I need to figure out how to complete wrapper.nix. If somebody has a suggestion please let me know.
