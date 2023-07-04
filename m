From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.05] python3Packages.bx-py-utils: disable a broken test on darwin
Date: Tue, 04 Jul 2023 13:20:37 +0000
Message-ID: <234867.c1620242191@nixpkgs.nixlore.dev>
In-Reply-To: <234867@nixpkgs.nixlore.dev>
References: <234867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234867#issuecomment-1620242191
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python3Packages.bx-py-utils python3Packages.bx-py-utils.passthru.tests
