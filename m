From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mariadb: support multiple versions
Date: Wed, 12 Jan 2022 20:41:49 +0000
Message-ID: <149684.c1011434638@nixpkgs.nixlore.dev>
In-Reply-To: <149684@nixpkgs.nixlore.dev>
References: <149684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149684#issuecomment-1011434638
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If enable build mariadb 10.4 with storage tokudb needed jamalloc 4.5.0.

We don't have that in nixpkgs anymore. What do you suggest? Disabling tokudb for older releases?
