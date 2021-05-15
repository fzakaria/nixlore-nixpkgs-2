From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eukleides: Fix build, expose tex package
Date: Sat, 15 May 2021 09:31:35 +0000
Message-ID: <122322.r660323888@nixpkgs.nixlore.dev>
In-Reply-To: <122322@nixpkgs.nixlore.dev>
References: <122322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122322#pullrequestreview-660323888
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for bearing with me! It looks good to me.

The `euktopdf` script does not work because `scheme-small` misses a bunch of packages, but we should do this in another PR.

Reviewed-by: xworld21 <xworld21@users.noreply.github.com>
