From: "iAmMrinal0" <iAmMrinal0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authy: 1.9.0 -> 2.1.0
Date: Fri, 01 Apr 2022 05:38:54 +0000
Message-ID: <164446.c1085445396@nixpkgs.nixlore.dev>
In-Reply-To: <164446@nixpkgs.nixlore.dev>
References: <164446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164446#issuecomment-1085445396
X-GitHub-Login: iAmMrinal0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and runs fine with the version it's updated to. Requires setting of allow insecure environment variable or permit `electron-9.4.4` insecure package because it's stuck on `electron_9` as you mentioned.
Thanks for the PR and for your patience, took me a while to get around to testing this.
