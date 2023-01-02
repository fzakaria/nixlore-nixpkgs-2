From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: fix build
Date: Mon, 02 Jan 2023 10:32:15 +0000
Message-ID: <208723.r1233657747@nixpkgs.nixlore.dev>
In-Reply-To: <208723@nixpkgs.nixlore.dev>
References: <208723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208723#pullrequestreview-1233657747
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] `pkgs.paperless` succeeds on `x86_64-linux`.
- `nixosTests.paperless` (still?) fails on `x86_64-linux`. This can be handled in another PR.

Reviewed-by: erikarvstedt <erikarvstedt@users.noreply.github.com>
