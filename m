From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces-scripted: remove network-setup unit if unused
Date: Mon, 13 Jun 2022 11:42:49 +0000
Message-ID: <176379.r1004194479@nixpkgs.nixlore.dev>
In-Reply-To: <176379@nixpkgs.nixlore.dev>
References: <176379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176379#pullrequestreview-1004194479
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

While there, can you move the "# Set the default gateway" line into the `optionalString` block?

Reviewed-by: klemensn <klemensn@users.noreply.github.com>
