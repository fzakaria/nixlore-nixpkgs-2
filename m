From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghcWithPackages: fix dylib path issues of the boot libraries for GHC 9.6.
Date: Tue, 27 Jun 2023 10:57:37 +0000
Message-ID: <224542.c1609270016@nixpkgs.nixlore.dev>
In-Reply-To: <224542@nixpkgs.nixlore.dev>
References: <224542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224542#issuecomment-1609270016
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this fixes the issue on aarch64-darwin as well for me.
