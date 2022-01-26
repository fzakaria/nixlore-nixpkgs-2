From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] treewide: remove some libglade dependents
Date: Wed, 26 Jan 2022 06:13:02 +0000
Message-ID: <155061.c1021897192@nixpkgs.nixlore.dev>
In-Reply-To: <155061@nixpkgs.nixlore.dev>
References: <155061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155061#issuecomment-1021897192
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please double-check your list. I think that a few packages have been included by mistake and should be kept in `nixpkgs` (to be understrood as: “not removed as part of this PR dedicated to `libglade`”): prooftree, ocamlgraph_gtk, camlimages, ocaml_cairo, monotoneViz, satysfi, glsurf.
