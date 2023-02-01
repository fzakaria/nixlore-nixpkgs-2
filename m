From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_20: 1.20rc3 -> 1.20
Date: Wed, 01 Feb 2023 21:49:44 +0000
Message-ID: <214047.c1412782709@nixpkgs.nixlore.dev>
In-Reply-To: <214047@nixpkgs.nixlore.dev>
References: <214047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214047#issuecomment-1412782709
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failures are just the skopeo passthru test, version is wrong but it still runs.
```
building '/nix/store/jp0fal6nah2j436vjgs86qzwspb3984f-skopeo-1.11.0-test-version.drv'...
Version string '1.11.0' not found!
The output was:
skopeo version 1.11.1-dev
```
