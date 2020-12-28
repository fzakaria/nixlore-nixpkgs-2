From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] smesh, pythonPackages.{pythonocc-core,cadquery}: Fix building on darwin
Date: Mon, 28 Dec 2020 18:33:02 +0000
Message-ID: <107806.c751822308@nixpkgs.nixlore.dev>
In-Reply-To: <107806@nixpkgs.nixlore.dev>
References: <107806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107806#issuecomment-751822308
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107806` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- cq-editor

  1 package failed to build:

- python37Packages.cadquery

  8 packages built:

- inkcut
- python37Packages.enamlx
- python37Packages.pythonocc-core
- python38Packages.enamlx
- python38Packages.pythonocc-core
- python39Packages.enamlx
- python39Packages.pythonocc-core
- smesh
