From: "yihuang" <yihuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix rocksdb rpath on macos
Date: Thu, 10 Aug 2023 11:28:15 +0000
Message-ID: <248100.c1673042315@nixpkgs.nixlore.dev>
In-Reply-To: <248100@nixpkgs.nixlore.dev>
References: <248100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248100#issuecomment-1673042315
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Problem is this also does it for the `rocksdb_7_10` package and `rocksdb_6_23`, which have `librocksdb.7.dylib` and `librocksdb.6.dylib` respectively. I think you'll have to sniff the major version.

done
