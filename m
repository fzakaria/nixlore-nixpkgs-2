From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 20.5.2.7 -> 20.11.4.13
Date: Wed, 02 Dec 2020 16:13:05 +0000
Message-ID: <105224.c737332819@nixpkgs.nixlore.dev>
In-Reply-To: <105224@nixpkgs.nixlore.dev>
References: <105224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105224#issuecomment-737332819
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  
  CMake Error at cmake/find/llvm.cmake:50 (message):
    Unsupported LLVM configuration, cannot enable LLVM
  Call Stack (most recent call first):
    CMakeLists.txt:440 (include)

```

hrm. Maybe I broke it.
