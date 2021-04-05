From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nats-server: 2.2.0 -> 2.2.1
Date: Mon, 05 Apr 2021 08:42:38 +0000
Message-ID: <118524.r627713421@nixpkgs.nixlore.dev>
In-Reply-To: <118524@nixpkgs.nixlore.dev>
References: <118524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118524#pullrequestreview-627713421
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/118524#issuecomment-813276589)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-118524]$ ./results/nats-server/bin/nats-server 
[27244] 2021/04/05 10:41:36.877203 [INF] Starting nats-server
[27244] 2021/04/05 10:41:36.877401 [INF]   Version:  2.2.1
[27244] 2021/04/05 10:41:36.877411 [INF]   Git:      [not set]
[27244] 2021/04/05 10:41:36.877432 [INF]   Name:     NA2BP25ELG6NIUYY2AC2XG3GDTZOETO6PQPZPTAYFHXQYEQEBU6XTO7C
[27244] 2021/04/05 10:41:36.877489 [INF]   ID:       NA2BP25ELG6NIUYY2AC2XG3GDTZOETO6PQPZPTAYFHXQYEQEBU6XTO7C
[27244] 2021/04/05 10:41:36.880784 [INF] Listening for client connections on 0.0.0.0:4222
[27244] 2021/04/05 10:41:36.882037 [INF] Server is ready
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
