From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.nocturne: init at unstable-2022-10-15
Date: Sun, 08 Jan 2023 03:35:49 +0000
Message-ID: <208847.c1374699185@nixpkgs.nixlore.dev>
In-Reply-To: <208847@nixpkgs.nixlore.dev>
References: <208847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208847#issuecomment-1374699185
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg succeeds, but `nixpkgs-review` fails to build this since (by default) it disallows the use of aliases, so probably this package should eschew them as well.
