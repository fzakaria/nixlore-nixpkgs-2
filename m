From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.twilio: 6.51.1 -> 6.56.0
Date: Sun, 11 Apr 2021 10:23:07 +0000
Message-ID: <119121.rc611165526@nixpkgs.nixlore.dev>
In-Reply-To: <119121.rc611164324@nixpkgs.nixlore.dev>
References: <119121@nixpkgs.nixlore.dev> <119121.rc611164324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119121#discussion_r611165526
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -347,6 +347,7 @@ in with py.pkgs; buildPythonApplication rec {
>      "uptime"
>      "vacuum"
>      "verisure"
> +    "wake_on_lan"

Yes, sorry. Came from another PR.
