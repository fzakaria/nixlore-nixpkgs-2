From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.mirage: init at 3.9.0
Date: Fri, 13 Nov 2020 09:54:28 +0000
Message-ID: <103040.c726666684@nixpkgs.nixlore.dev>
In-Reply-To: <103040@nixpkgs.nixlore.dev>
References: <103040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103040#issuecomment-726666684
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be a good idea to wrap `bin/mirage` to add some runtime dependencies to `PATH` like `dune`.
