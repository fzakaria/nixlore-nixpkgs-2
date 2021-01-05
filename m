From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add scipy and pyyaml to FreeCAD, fix vtk8 build on gcc10
Date: Tue, 05 Jan 2021 10:00:17 +0000
Message-ID: <108424.c754534825@nixpkgs.nixlore.dev>
In-Reply-To: <108424@nixpkgs.nixlore.dev>
References: <108424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108424#issuecomment-754534825
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ppenguin there is this patch to make VTK8 compiles with GCC10 https://gitweb.gentoo.org/repo/gentoo.git/tree/sci-libs/vtk/files/vtk-8.2.0-gcc-10.patch?id=c4256f68d3589570443075eccbbafacf661f785f

@tfmoraes Thanks, I actually found that one but since I just started (yesterday) with `nix` I haven't learnt how to integrate patches yet. But I agree it's better to integrate that patch. Will try...
