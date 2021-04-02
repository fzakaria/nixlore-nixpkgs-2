From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD segfaults on nixos-unstable when spaceNav support is enabled
Date: Fri, 02 Apr 2021 15:03:18 +0000
Message-ID: <115150.c812568670@nixpkgs.nixlore.dev>
In-Reply-To: <115150@nixpkgs.nixlore.dev>
References: <115150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115150#issuecomment-812568670
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a PR that fixes the segfaults: #118327.  FreeCAD, Blender, and OpenSCAD now work out of the box for me with a space mouse.
