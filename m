From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos options markdown: fix html escaping
Date: Sun, 06 Nov 2022 16:35:07 +0000
Message-ID: <199770.r1169623919@nixpkgs.nixlore.dev>
In-Reply-To: <199770@nixpkgs.nixlore.dev>
References: <199770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199770#pullrequestreview-1169623919
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

the commonmark spec explicitly allows this. if any renderer mishandles these it's probably buggy.

Reviewed-by: pennae <pennae@users.noreply.github.com>
