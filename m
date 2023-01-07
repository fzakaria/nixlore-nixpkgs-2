From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.35.0 -> 1.36.0
Date: Sat, 07 Jan 2023 11:22:28 +0000
Message-ID: <209106.r1239654382@nixpkgs.nixlore.dev>
In-Reply-To: <209106@nixpkgs.nixlore.dev>
References: <209106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209106#pullrequestreview-1239654382
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you verify `nix-build pkgs/stdenv/linux/make-bootstrap-tools.nix -A test` like the comment in the expression says?

IMHO it's a bit much to inline the upstream changelog -- can't we link to it instead?
