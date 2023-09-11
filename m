From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.postgis: 3.3.3 -> 3.4.0
Date: Mon, 11 Sep 2023 00:05:05 +0000
Message-ID: <254324.c1712979494@nixpkgs.nixlore.dev>
In-Reply-To: <254324@nixpkgs.nixlore.dev>
References: <254324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254324#issuecomment-1712979494
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Should mark the pg11 version as broken.

yes, it's in the meta attribute:
https://github.com/NixOS/nixpkgs/blob/dfde9c83bce9e6c2bc903dfc1bca3bf93b3f52de/pkgs/servers/sql/postgresql/ext/postgis.nix#L79
