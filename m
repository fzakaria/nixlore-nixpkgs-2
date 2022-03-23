From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctop: 0.7.6 -> 0.7.7
Date: Wed, 23 Mar 2022 10:50:05 +0000
Message-ID: <165425.r918567372@nixpkgs.nixlore.dev>
In-Reply-To: <165425@nixpkgs.nixlore.dev>
References: <165425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165425#pullrequestreview-918567372
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/165425#issuecomment-1076221593)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-165425]$ ./results/ctop/bin/ctop -v
ctop version 0.7.7, build v0.7.7 go1.17.7
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
