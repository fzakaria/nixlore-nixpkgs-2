From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 22.8.5.29 -> 23.3.1.2823
Date: Wed, 17 May 2023 23:08:03 +0000
Message-ID: <227520.c1552197254@nixpkgs.nixlore.dev>
In-Reply-To: <227520@nixpkgs.nixlore.dev>
References: <227520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227520#issuecomment-1552197254
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

top-level.nix also contains references to llvmPackages_14 that are passed into the clickhouse callPackage
