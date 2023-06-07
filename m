From: "tm-drtina" <tm-drtina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] abseil-cpp: unpin used version
Date: Wed, 07 Jun 2023 23:08:10 +0000
Message-ID: <236328.c1581626047@nixpkgs.nixlore.dev>
In-Reply-To: <236328@nixpkgs.nixlore.dev>
References: <236328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236328#issuecomment-1581626047
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remaining work:
- [ ] dragonflydb: uses 202111
- [ ] redpanda-server: uses 202103
- [ ] grpc: uses 202206, rebuilds a lot of packages
- [ ] protobuf3_{19,20,21}: uses 202103, rebuilds a lot of packages
- [ ] or-tools: bumped to 202206
- [ ] python3Packages.dm-tree: uses 202103
