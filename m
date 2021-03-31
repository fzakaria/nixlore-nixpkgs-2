From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/config: move nano to defaultPackages
Date: Wed, 31 Mar 2021 06:58:01 +0000
Message-ID: <97565.r624950330@nixpkgs.nixlore.dev>
In-Reply-To: <97565@nixpkgs.nixlore.dev>
References: <97565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97565#pullrequestreview-624950330
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good!

This should not cause any issue. Maybe when someone set's the option to empty list, it could cause unexpected behavior.

If this causes bigger issues, it can get reverted before the release.

Reviewed-by: davidak <davidak@users.noreply.github.com>
