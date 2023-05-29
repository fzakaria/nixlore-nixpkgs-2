From: "imlonghao" <imlonghao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgmatic: 1.7.9 -> 1.7.14
Date: Mon, 29 May 2023 03:00:13 +0000
Message-ID: <233469.r1448680893@nixpkgs.nixlore.dev>
In-Reply-To: <233469@nixpkgs.nixlore.dev>
References: <233469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233469#pullrequestreview-1448680893
X-GitHub-Login: imlonghao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM,

- files in ./result/bin/ work for me
- .service/.timer file checked, no change by upstream

---

Result of `nixpkgs-review pr 233469` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- borgmatic
- borgmatic.dist

Reviewed-by: imlonghao <imlonghao@users.noreply.github.com>
