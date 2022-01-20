From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.lablgtk3:_3.1.1_=E2=86=92_3.1.2?=
Date: Thu, 20 Jan 2022 11:54:46 +0000
Message-ID: <154869.c1017422382@nixpkgs.nixlore.dev>
In-Reply-To: <154869@nixpkgs.nixlore.dev>
References: <154869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154869#issuecomment-1017422382
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl The use of the GitHub archive instead of a dune-release tarball like previously has broken the version detection. See https://github.com/coq-community/coq-nix-toolbox/pull/92#issuecomment-1017421131.

@garrigue Is this a mistake that there is no dune-release tarball in the assets for this new release?
