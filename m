From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddosify: 0.6.0 -> 0.7.1
Date: Wed, 29 Dec 2021 09:50:56 +0000
Message-ID: <152568.r841294678@nixpkgs.nixlore.dev>
In-Reply-To: <152568@nixpkgs.nixlore.dev>
References: <152568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152568#pullrequestreview-841294678
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/152568#issuecomment-1002508543)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-152568]$ ./results/ddosify/bin/ddosify -version
Version:        0.7.1
Git commit:     unknown
Built           2021-12-29T09:49:27Z
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
