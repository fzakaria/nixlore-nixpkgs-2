From: "garrigue" <garrigue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.lablgtk3:_3.1.1_=E2=86=92_3.1.2?=
Date: Thu, 20 Jan 2022 11:59:07 +0000
Message-ID: <154869.c1017425449@nixpkgs.nixlore.dev>
In-Reply-To: <154869@nixpkgs.nixlore.dev>
References: <154869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154869#issuecomment-1017425449
X-GitHub-Login: garrigue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did the release by hand rather than using dune-release, but this was probably a bad idea in the end.
The opam package was fixed to allow version detection, without a new release. Do you access the release without opam?
