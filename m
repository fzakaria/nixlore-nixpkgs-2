From: "matrss" <matrss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getoptions: Don't require busybox on macOS
Date: Tue, 09 May 2023 18:01:14 +0000
Message-ID: <230869.r1419162787@nixpkgs.nixlore.dev>
In-Reply-To: <230869@nixpkgs.nixlore.dev>
References: <230869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230869#pullrequestreview-1419162787
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- `nix run nixpkgs#nixpkgs-review -- pr 230869` ran without issues
- building on NixOS `x86_64-linux` works fine
- resulting executables seem to function, although I do not have a proper project to test them on ATM

Apart from the one suggestion this looks good to me. Thank you for the contribution!
