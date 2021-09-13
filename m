From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: use default PATH in FHS environments
Date: Mon, 13 Sep 2021 21:13:48 +0000
Message-ID: <126448.r753234965@nixpkgs.nixlore.dev>
In-Reply-To: <126448@nixpkgs.nixlore.dev>
References: <126448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126448#pullrequestreview-753234965
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This change makes sense to me for FHS environments. It does not look like it could affect anything else and I think the small number of changed packages `nixpkgs-review` picks up also confirms that.

Reviewed-by: mschwaig <mschwaig@users.noreply.github.com>
