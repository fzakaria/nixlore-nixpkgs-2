From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pybind11: work around clang check
Date: Fri, 13 Oct 2023 13:26:14 +0000
Message-ID: <253031.c1761518338@nixpkgs.nixlore.dev>
In-Reply-To: <253031@nixpkgs.nixlore.dev>
References: <253031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253031#issuecomment-1761518338
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fridh, @hexa, @jonringer, @tjni, pinging because you're listed as part of the Python team in [team-list.nix](https://github.com/NixOS/nixpkgs/blob/c252527954911c466a66f01412fd459561b080f0/maintainers/team-list.nix). I've raised this PR in #python two times but seemingly gotten no response. The changes touch `mk-python-derivation.nix` so we're looking for acceptance from a Python maintainer.
