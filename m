From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: add discardPolicy option
Date: Wed, 12 May 2021 16:22:55 +0000
Message-ID: <107728.r658110116@nixpkgs.nixlore.dev>
In-Reply-To: <107728@nixpkgs.nixlore.dev>
References: <107728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107728#pullrequestreview-658110116
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

Edit: I'm not sure whether it makes sense to add a test for this, otherwise this corresponds to the parameter description given in the `swapon(8)` man page.

Reviewed-by: futile <futile@users.noreply.github.com>
