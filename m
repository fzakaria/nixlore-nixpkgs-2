From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nats-top: fix version
Date: Sun, 02 Jul 2023 18:32:24 +0000
Message-ID: <241123.r1509658125@nixpkgs.nixlore.dev>
In-Reply-To: <241123@nixpkgs.nixlore.dev>
References: <241123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241123#pullrequestreview-1509658125
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/241123#issuecomment-1616766555)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-241123]$ ./results/nats-top/bin/nats-top -v
nats-top v0.6.1
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
