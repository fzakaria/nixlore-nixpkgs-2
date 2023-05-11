From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb_toolkit 1.14.0 -> 1.16.0
Date: Thu, 11 May 2023 11:12:46 +0000
Message-ID: <231265.c1543802248@nixpkgs.nixlore.dev>
In-Reply-To: <231265@nixpkgs.nixlore.dev>
References: <231265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231265#issuecomment-1543802248
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 231265` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- postgresql11JitPackages.timescaledb_toolkit
- postgresql11Packages.timescaledb_toolkit
- postgresqlJitPackages.timescaledb_toolkit (postgresql14JitPackages.timescaledb_toolkit)
- postgresql14Packages.timescaledb_toolkit
- postgresql15JitPackages.timescaledb_toolkit
- postgresql15Packages.timescaledb_toolkit

  4 packages built:

- postgresql12JitPackages.timescaledb_toolkit
- postgresql12Packages.timescaledb_toolkit
- postgresql13JitPackages.timescaledb_toolkit
- postgresql13Packages.timescaledb_toolkit
