From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinyin-tool: init at 0.1.3
Date: Sat, 07 Aug 2021 01:38:32 +0000
Message-ID: <132951.r724779616@nixpkgs.nixlore.dev>
In-Reply-To: <132951@nixpkgs.nixlore.dev>
References: <132951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132951#pullrequestreview-724779616
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg darwin failed with 
```
  = note: ld: framework not found Security
          clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
```
so these might make it compile on darwin
