From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bluespec: 2022.1 -> 2023.1
Date: Fri, 24 Mar 2023 00:24:47 +0000
Message-ID: <222815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222815
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Incremental Bluespec release. 

[release notes](https://github.com/B-Lang-org/bsc/releases/tag/2023.01)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [n/a] aarch64-linux
  - [n/a] x86_64-darwin
  - [n/a] aarch64-darwin
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] run `make check SYSTEMCTEST=0 TEST_RELEASE=...` in testsuite director
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/222815
base-commit: a64e169e396460d6b5763a1de1dd197df8421688
