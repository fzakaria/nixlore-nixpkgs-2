From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nats-server: 2.1.9 -> 2.2.0
Date: Mon, 15 Mar 2021 21:39:21 +0000
Message-ID: <116433.r612665417@nixpkgs.nixlore.dev>
In-Reply-To: <116433@nixpkgs.nixlore.dev>
References: <116433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116433#pullrequestreview-612665417
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116433#issuecomment-799708995)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-116433]$ ./results/nats-server/bin/nats-server 
[22913] 2021/03/15 22:32:18.125610 [INF] Starting nats-server
[22913] 2021/03/15 22:32:18.125704 [INF]   Version:  2.2.0
[...]
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
