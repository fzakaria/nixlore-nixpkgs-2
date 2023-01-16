From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installation-cd-minimal: include HTML doc
Date: Mon, 16 Jan 2023 11:06:20 +0000
Message-ID: <211053.r1249974419@nixpkgs.nixlore.dev>
In-Reply-To: <211053@nixpkgs.nixlore.dev>
References: <211053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211053#pullrequestreview-1249974419
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

3MB on the image sounds like a reasonable tradeoff. chances are very high that the manua is going to be downloaded at least *anyway*, so where we put it really doesn't matter that much. (and the iso squashfs is compressed, so we wouldn't save much traffic by downloading from cache either)

Reviewed-by: pennae <pennae@users.noreply.github.com>
