From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD segfaults on nixos-unstable when spaceNav support is enabled
Date: Sun, 11 Apr 2021 18:23:45 +0000
Message-ID: <115150.c817350878@nixpkgs.nixlore.dev>
In-Reply-To: <115150@nixpkgs.nixlore.dev>
References: <115150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115150#issuecomment-817350878
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rien Do you have a backtrace?  FreeCAD works for me whether the `spnav.sock` file is present or not, so maybe the segfault isn't due to spnav.
