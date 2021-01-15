From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nufraw: segmentation fault
Date: Fri, 15 Jan 2021 13:50:29 +0000
Message-ID: <109444.c760953059@nixpkgs.nixlore.dev>
In-Reply-To: <109444@nixpkgs.nixlore.dev>
References: <109444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109444#issuecomment-760953059
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started a branch (see https://github.com/asbachb/nixpkgs/tree/bugfix/nufraw/pkgs/development/libraries/lensfun) which applies the archlinux patch for `lensfun` package which seems to fix the segmentation fault problem.

Nevertheless the resulting image is just black.
