From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grype: 0.17.0 -> 0.19.0
Date: Thu, 16 Sep 2021 20:32:05 +0000
Message-ID: <138121.r756772263@nixpkgs.nixlore.dev>
In-Reply-To: <138121@nixpkgs.nixlore.dev>
References: <138121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138121#pullrequestreview-756772263
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/138121#issuecomment-921223572)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-138121]$ ./results/grype/bin/grype version
Application:          grype
Version:              0.19.0
BuildDate:            [not provided]
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
