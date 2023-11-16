From: "lizelive" <lizelive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Thu, 16 Nov 2023 21:58:43 +0000
Message-ID: <257780.c1815380655@nixpkgs.nixlore.dev>
In-Reply-To: <257780@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#issuecomment-1815380655
X-GitHub-Login: lizelive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one important thing that is missing from nix's blender is https://docs.blender.org/api/current/info_advanced_blender_as_bpy.html

also pkgs.blender.withPackages is prefered over blender-with-packages
