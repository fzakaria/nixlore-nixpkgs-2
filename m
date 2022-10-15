From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyuv: fix & enable for darwin
Date: Sat, 15 Oct 2022 20:55:25 +0000
Message-ID: <196172.r1143227131@nixpkgs.nixlore.dev>
In-Reply-To: <196172@nixpkgs.nixlore.dev>
References: <196172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196172#pullrequestreview-1143227131
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works for me.

Looks like macports is using a similar workaround: https://github.com/macports/macports-ports/blob/f2c0c7b93c6dfd0be45f9e5d30fa463cb3bfefa7/multimedia/libyuv/files/patch-link-against-libjpeg.diff

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
