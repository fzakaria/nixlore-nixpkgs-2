From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.howdoi: 2.0.19 -> 2.0.20 enable more tests, unmark broken on aarch64-linux
Date: Sat, 17 Jun 2023 10:23:09 +0000
Message-ID: <238203.c1595701819@nixpkgs.nixlore.dev>
In-Reply-To: <238203@nixpkgs.nixlore.dev>
References: <238203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238203#issuecomment-1595701819
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python3Packages.howdoi python3Packages.howdoi.passthru.tests
