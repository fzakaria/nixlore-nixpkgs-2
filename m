From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: add 4.15 version
Date: Tue, 14 Mar 2023 21:16:13 +0000
Message-ID: <121513.c1468856481@nixpkgs.nixlore.dev>
In-Reply-To: <121513@nixpkgs.nixlore.dev>
References: <121513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121513#issuecomment-1468856481
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank 4.15 is unsupported and only receives security updates. We would still need an actual update to 4.17 and radhus indicated they didn't have time to maintain it.

https://xenbits.xen.org/docs/unstable/support-matrix.html

Also what happened in [`a9926eb` (#121513)](https://github.com/NixOS/nixpkgs/pull/121513/commits/a9926eb5ec9c4df3913b306ff0ca3b9d0ba319b6)?
