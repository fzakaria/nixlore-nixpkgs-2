From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma5: add excludePackages option
Date: Mon, 13 Jun 2022 11:12:13 +0000
Message-ID: <177389.r1004162344@nixpkgs.nixlore.dev>
In-Reply-To: <177389@nixpkgs.nixlore.dev>
References: <177389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177389#pullrequestreview-1004162344
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks fine and makes sense to me.

Surely there are more packages which ought to be in `optionalPackages` rather than `requiredPackages`, but these can always be moved later.

Reviewed-by: klemensn <klemensn@users.noreply.github.com>
