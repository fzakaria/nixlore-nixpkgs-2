From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-install: add support for flakes
Date: Fri, 04 Sep 2020 17:34:19 +0000
Message-ID: <95194.r482837143@nixpkgs.nixlore.dev>
In-Reply-To: <95194@nixpkgs.nixlore.dev>
References: <95194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95194#pullrequestreview-482837143
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM (did all of my reviewing on IRC).

(Note that a slight difference from previous revisions of this PR is the addition of `--experimental-features` flags where necessary, so that we don't rely on a nix.conf with the proper settings enabled.)

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
