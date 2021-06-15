From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irony-server: fix darwin build
Date: Tue, 15 Jun 2021 02:39:38 +0000
Message-ID: <126893.c861125615@nixpkgs.nixlore.dev>
In-Reply-To: <126893@nixpkgs.nixlore.dev>
References: <126893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126893#issuecomment-861125615
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this fixes the build on darwin. Before backporting to release-21.05, this should target the master branch.
