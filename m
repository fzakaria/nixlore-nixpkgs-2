From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] insync: 3.3.5.40925 -> 3.8.5.50499
Date: Tue, 09 May 2023 11:24:37 +0000
Message-ID: <205954.c1539993807@nixpkgs.nixlore.dev>
In-Reply-To: <205954@nixpkgs.nixlore.dev>
References: <205954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205954#issuecomment-1539993807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't use steam-run as it is giant and has a proprietary dependencies on steam, use a plain fhs instead and add the libraries that are required to it.
