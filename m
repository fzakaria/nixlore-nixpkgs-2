From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp_4: init at 4.0.1
Date: Tue, 14 Sep 2021 00:56:39 +0000
Message-ID: <137707.c918704238@nixpkgs.nixlore.dev>
In-Reply-To: <137707@nixpkgs.nixlore.dev>
References: <137707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137707#issuecomment-918704238
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137707` at b72e9821 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- arrow-cpp_5

  1 package built successfully:

- arrow-cpp_4

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchFromGitHub`.
Near pkgs/development/libraries/arrow-cpp/generic.nix:6:3:
```
  |
6 | , fetchFromGitHub
  |   ^
```
--------

Result of `nixpkgs-review pr 137707` at b72e9821 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- arrow-cpp_5

  1 package built successfully:

- arrow-cpp_4
