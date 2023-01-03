From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blender: 3.3.1 -> 3.4.1
Date: Tue, 03 Jan 2023 23:54:28 +0000
Message-ID: <208434.c1370340230@nixpkgs.nixlore.dev>
In-Reply-To: <208434@nixpkgs.nixlore.dev>
References: <208434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208434#issuecomment-1370340230
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
patching file CMakeLists.txt
Hunk #1 succeeded at 1731 with fuzz 1 (offset -163 lines).
patching file build_files/cmake/platform/platform_apple.cmake
Hunk #1 succeeded at 68 with fuzz 1 (offset 8 lines).
Hunk #2 succeeded at 110 (offset 13 lines).
Hunk #3 FAILED at 113.
Hunk #4 succeeded at 129 (offset -13 lines).
Hunk #5 succeeded at 141 (offset -13 lines).
Hunk #6 succeeded at 243 (offset -23 lines).
Hunk #7 succeeded at 329 (offset -65 lines).
1 out of 7 hunks FAILED -- saving rejects to file build_files/cmake/platform/platform_apple.cmake.rej
```
