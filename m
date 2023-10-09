From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pybind11: work around clang check
Date: Mon, 09 Oct 2023 15:00:41 +0000
Message-ID: <253031.c1753178107@nixpkgs.nixlore.dev>
In-Reply-To: <253031@nixpkgs.nixlore.dev>
References: <253031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253031#issuecomment-1753178107
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to GitHub, there’s a merge conflict, which I need to fix.

It would also be nice to get feedback from Python maintainers because this is changing `mk-python-derivation` to allow the `stdenv` to be overridden.
