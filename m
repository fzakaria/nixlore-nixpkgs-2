From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fritzconnection: 1.4.2 -> 1.5.0
Date: Tue, 04 May 2021 17:44:39 +0000
Message-ID: <121434.rc625981870@nixpkgs.nixlore.dev>
In-Reply-To: <121434.rc625955976@nixpkgs.nixlore.dev>
References: <121434@nixpkgs.nixlore.dev> <121434.rc625955976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121434#discussion_r625981870
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -264,6 +264,7 @@ in with py.pkgs; buildPythonApplication rec {
>      "folder"
>      "folder_watcher"
>      "freebox"
> +    "fritz"

At the very bottom of the very top! :wink:
