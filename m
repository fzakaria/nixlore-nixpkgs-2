From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cassandra-driver: fix build by packaging new dependencies
Date: Wed, 27 Jan 2021 22:22:13 +0000
Message-ID: <100989.c768617738@nixpkgs.nixlore.dev>
In-Reply-To: <100989@nixpkgs.nixlore.dev>
References: <100989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100989#issuecomment-768617738
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated, retested macos 10.14, non-nixos linux.

@ofborg build python37Packages.cassandra-driver python38Packages.cassandra-driver  python39Packages.cassandra-driver
