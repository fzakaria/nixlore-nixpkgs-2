From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: 0.5.4 -> 0.5.9
Date: Sat, 12 Feb 2022 07:38:11 +0000
Message-ID: <159369.c1037044109@nixpkgs.nixlore.dev>
In-Reply-To: <159369@nixpkgs.nixlore.dev>
References: <159369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159369#issuecomment-1037044109
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really think the FHS method provided in [this post](https://github.com/NixOS/nixpkgs/pull/152790#issuecomment-1023255761) is better than current proposition, because I don't think my pull request fixes the bundled `git` problem. Should we adopt the derivation in that post instead?
