From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: set localstatedir
Date: Mon, 29 Mar 2021 17:17:54 +0000
Message-ID: <112886.c809557125@nixpkgs.nixlore.dev>
In-Reply-To: <112886@nixpkgs.nixlore.dev>
References: <112886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112886#issuecomment-809557125
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to merge this one.  The reason I used a sed is that there's a
lot of churn in that file, so patches will keep breaking with new QEMU
versions.

Sorry for not being around @RaitoBezarius, and thanks for your work in
the meantime.
