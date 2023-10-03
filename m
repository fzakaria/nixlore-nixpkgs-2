From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] nixos/systemd: don't require network-online.target for multi-user.target
Date: Tue, 03 Oct 2023 01:05:06 +0000
Message-ID: <258680.c1744001456@nixpkgs.nixlore.dev>
In-Reply-To: <258680@nixpkgs.nixlore.dev>
References: <258680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258680#issuecomment-1744001456
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Firefox shouldn't have to be built if you use a revision where it's built, rebase onto nixos-unstable to not require hydra to build anything else than the tests.

Yes, but the tests themselves are also very annoying and resource intensive to build hahaha.
