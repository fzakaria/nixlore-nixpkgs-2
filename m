From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: Don't duplicate values when prefixing/suffixing, add tests
Date: Mon, 31 Jan 2022 20:08:53 +0000
Message-ID: <128503.r868363699@nixpkgs.nixlore.dev>
In-Reply-To: <128503@nixpkgs.nixlore.dev>
References: <128503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128503#pullrequestreview-868363699
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I had forgotten about this. I can build openssl with this PR and I read the logic again and it looks fine. (the trick of adding and then removing the delimiter is very nice !)

I am inclined to merge if you solve the merge conflict.

Reviewed-by: symphorien <symphorien@users.noreply.github.com>
