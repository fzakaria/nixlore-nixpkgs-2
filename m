From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] nixos make-disk-image: fix permissions of /build
Date: Sat, 11 Jul 2020 18:55:02 +0000
Message-ID: <92952.c657111637@nixpkgs.nixlore.dev>
In-Reply-To: <92952@nixpkgs.nixlore.dev>
References: <92952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92952#issuecomment-657111637
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This shouldn't be necessary, considering https://github.com/NixOS/nixpkgs/pull/90431 (which introduced this problem) isn't present on 20.03.
