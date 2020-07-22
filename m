From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udpt: 2017-09-27 -> 3.1.1
Date: Wed, 22 Jul 2020 18:01:53 +0000
Message-ID: <93586.c662601188@nixpkgs.nixlore.dev>
In-Reply-To: <93586@nixpkgs.nixlore.dev>
References: <93586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93586#issuecomment-662601188
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli okay this is weird, i get a different vendor checksum on the current nixpkgs master compared to nixos-20.03 ... were there some breaking changes on master regarding cargo checksum generation? i tested with e2bb73ce5f786b83e984b80199112f86b8a6cc9d (20.03) as well as 55079328c219fb53f3120a34fdba3a80d3be601b (master)
