From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fly: 7.0.0 -> 7.1.0
Date: Wed, 17 Mar 2021 18:19:02 +0000
Message-ID: <116614.r614649097@nixpkgs.nixlore.dev>
In-Reply-To: <116614@nixpkgs.nixlore.dev>
References: <116614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116614#pullrequestreview-614649097
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me. I guess the `writeText` argument should be removed since it's not used, but I can push that change in an independent PR since it's orthogonal to this upgrade.

Reviewed-by: ivanbrennan <ivanbrennan@users.noreply.github.com>
