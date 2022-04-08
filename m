From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xgboost: checkPhase demands GPUs when built with cudaSupport
Date: Fri, 08 Apr 2022 22:03:18 +0000
Message-ID: <167931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167931
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing build: [[233]](https://hercules-ci.com/accounts/github/SomeoneSerge/derivations/%2Fnix%2Fstore%2F0la8zlmdr0r6z700w8nc2dny3ji47fn3-xgboost-1.5.2.drv/log?via-job=bb35aaa9-52f1-4846-ba13-22a8f90c0ea3).

CC @NixOS/cuda-maintainers @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167931
