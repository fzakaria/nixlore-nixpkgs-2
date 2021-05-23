From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igraph,arpack: correct libblas.dylib's path on darwin, fixing python3Packages.python-igraph
Date: Sun, 23 May 2021 08:56:51 +0000
Message-ID: <124068.c846528637@nixpkgs.nixlore.dev>
In-Reply-To: <124068@nixpkgs.nixlore.dev>
References: <124068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124068#issuecomment-846528637
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we disable python-igraph's tests? They are super flaky.
