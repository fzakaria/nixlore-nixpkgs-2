From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hydrus: 497 -> 500
Date: Sat, 17 Sep 2022 05:17:20 +0000
Message-ID: <190204.rc973542071@nixpkgs.nixlore.dev>
In-Reply-To: <190204.rc967627603@nixpkgs.nixlore.dev>
References: <190204@nixpkgs.nixlore.dev> <190204.rc967627603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190204#discussion_r973542071
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sublime-music/default.nix b/pkgs/applications/audio/sublime-music/default.nix
> @@ -28,9 +28,12 @@ python3Packages.buildPythonApplication rec {
>    nativeBuildInputs = [

I don't think this is very relevant and I am not comfortable doing style changes (even if I largely agree with them) to packages I hold no stake in. As long as we don't have any published standards that should in my principled opinion be left to the "owners" of the package.
