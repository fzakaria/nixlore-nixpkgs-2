From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antlr: make 4.8 default
Date: Sun, 20 Jun 2021 11:08:31 +0000
Message-ID: <127545.c864537152@nixpkgs.nixlore.dev>
In-Reply-To: <127545@nixpkgs.nixlore.dev>
References: <127545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127545#issuecomment-864537152
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sqlitebrowser doesn’t actually use ANTLR anymore [it looks like](https://github.com/sqlitebrowser/sqlitebrowser/commit/ce66c1da20d15e8211a14db13f63cd42c2ede770) so I removed it.

cc @peterhoeg
