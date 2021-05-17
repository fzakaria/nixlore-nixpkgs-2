From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qca-qt5: fix darwin build
Date: Mon, 17 May 2021 19:03:31 +0000
Message-ID: <123391.r661312379@nixpkgs.nixlore.dev>
In-Reply-To: <123391@nixpkgs.nixlore.dev>
References: <123391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123391#pullrequestreview-661312379
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fixes build for me on macos 10.15 :+1:, doesn't affect linux.

Fails to build `libsForQt5.qoauth` `libsForQt514.qoauth` `libsForQt515.qoauth`, but that's a problem for another day..

Reviewed-by: risicle <risicle@users.noreply.github.com>
