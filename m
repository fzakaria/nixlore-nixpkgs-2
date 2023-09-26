From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adding vscoq language server
Date: Tue, 26 Sep 2023 12:09:39 +0000
Message-ID: <256515.r1644100029@nixpkgs.nixlore.dev>
In-Reply-To: <256515@nixpkgs.nixlore.dev>
References: <256515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256515#pullrequestreview-1644100029
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dune, ocaml, and findlib inputs are brought implicitly by buildDunePackages.

Are you sure you need all bash, hostname, time?
