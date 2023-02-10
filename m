From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: fix rocksdb build under mingw64
Date: Fri, 10 Feb 2023 03:44:16 +0000
Message-ID: <215502.c1425133135@nixpkgs.nixlore.dev>
In-Reply-To: <215502@nixpkgs.nixlore.dev>
References: <215502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215502#issuecomment-1425133135
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Final check before merging:

@ofborg build pkgsCross.mingwW64.rocksdb
