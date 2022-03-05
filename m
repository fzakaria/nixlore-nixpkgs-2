From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-jsonnet: add jsonnet-deps and jsonnet-lint
Date: Sat, 05 Mar 2022 19:30:26 +0000
Message-ID: <160859.r901003519@nixpkgs.nixlore.dev>
In-Reply-To: <160859@nixpkgs.nixlore.dev>
References: <160859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160859#pullrequestreview-901003519
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 160859` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- go-jsonnet

---
```session
$ tree -ah results/go-jsonnet
results/go-jsonnet
└── [4.0K]  bin
    ├── [5.2M]  jsonnet
    ├── [3.0M]  jsonnet-deps
    ├── [3.4M]  jsonnetfmt
    └── [3.2M]  jsonnet-lint
```
4 binaries working

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
