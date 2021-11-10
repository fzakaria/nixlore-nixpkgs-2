From: "arbourd" <arbourd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-sql-proxy: 1.26.0 -> 1.27.0
Date: Wed, 10 Nov 2021 22:17:25 +0000
Message-ID: <144511.c965797999@nixpkgs.nixlore.dev>
In-Reply-To: <144511@nixpkgs.nixlore.dev>
References: <144511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144511#issuecomment-965797999
X-GitHub-Login: arbourd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to include `mainProgram = "cloud_sql_proxy"` to make `nix run` play nice @nicknovitski
