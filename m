From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: fetchZip: repack option to recompress the output
Date: Fri, 22 Sep 2023 15:34:34 +0000
Message-ID: <255657.c1731624841@nixpkgs.nixlore.dev>
In-Reply-To: <255657@nixpkgs.nixlore.dev>
References: <255657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255657#issuecomment-1731624841
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we can ask upstream to do that
there is an [upstream issue](https://gitlab.com/kicad/libraries/kicad-packages3D/-/issues/369) about compressing the 3D models there and i've noted the utility to us

and i agree that that would be the most elegant solution
(note that it has some history associated with it, so i don't expect that to happen promptly)

but this issue is about nixpkgs not providing a good workaround for this kind of problem
so even if my specific case is resolved, i'll keep this issue open
