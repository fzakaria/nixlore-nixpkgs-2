From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.watchfiles: fix sandbox darwin build
Date: Tue, 08 Aug 2023 23:58:24 +0000
Message-ID: <247965.c1670462652@nixpkgs.nixlore.dev>
In-Reply-To: <247965@nixpkgs.nixlore.dev>
References: <247965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247965#issuecomment-1670462652
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python310Packages.watchfiles python310Packages.watchfiles.passthru.tests
