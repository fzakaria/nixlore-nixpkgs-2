From: "yihuang" <yihuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_21: bootstrap from 1.21
Date: Mon, 21 Aug 2023 03:30:20 +0000
Message-ID: <246935.c1685573615@nixpkgs.nixlore.dev>
In-Reply-To: <246935@nixpkgs.nixlore.dev>
References: <246935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246935#issuecomment-1685573615
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I try to use the go 1.21 in current master branch, but always get error: "GOPROXY list is not the empty string, but contains no entries".

it's fixed by this: https://github.com/NixOS/nixpkgs/pull/250472
