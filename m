From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Thu, 29 Dec 2022 17:48:07 +0000
Message-ID: <177578.rc1059080261@nixpkgs.nixlore.dev>
In-Reply-To: <177578.patch.e138e656c7c3@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.patch.e138e656c7c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r1059080261
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/3/pkg_config_additions.patch b/pkgs/development/tools/godot/3/pkg_config_additions.patch
> @@ -1,33 +1,47 @@
>  diff --git a/platform/x11/detect.py b/platform/x11/detect.py

Maybe put the .patch files in a patch folder for better org?
