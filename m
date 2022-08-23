From: "timothyklim" <timothyklim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 5.2.0 -> 5.3.0
Date: Tue, 23 Aug 2022 09:01:01 +0000
Message-ID: <187943.c1223772719@nixpkgs.nixlore.dev>
In-Reply-To: <187943@nixpkgs.nixlore.dev>
References: <187943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187943#issuecomment-1223772719
X-GitHub-Login: timothyklim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you can repro them by running nix-build -A bazel_5.tests

```
INFO: Elapsed time: 22.599s, Critical Path: 18.60s
INFO: 404 processes: 21 internal, 380 linux-sandbox, 3 worker.
INFO: Build completed successfully, 404 total actions
INFO: Build completed successfully, 404 total actions
```
