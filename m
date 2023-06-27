From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.carton-lwt: Disable tests
Date: Tue, 27 Jun 2023 20:13:13 +0000
Message-ID: <240146.c1610151598@nixpkgs.nixlore.dev>
In-Reply-To: <240146@nixpkgs.nixlore.dev>
References: <240146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240146#issuecomment-1610151598
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, the tests are broken due to a recent update of git
https://github.com/mirage/ocaml-git/issues/617

This PR is subsumed by #239315
