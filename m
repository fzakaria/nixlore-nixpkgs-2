From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwncat: 0.1.0 -> 0.1.1
Date: Mon, 05 Apr 2021 18:49:54 +0000
Message-ID: <118606.r628070743@nixpkgs.nixlore.dev>
In-Reply-To: <118606@nixpkgs.nixlore.dev>
References: <118606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118606#pullrequestreview-628070743
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/118606#issuecomment-813566326)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-118606]$ ./results/pwncat/bin/pwncat -z 127.0.0.1 22
Scanning 1 ports
[+]    22/TCP open   (IPv4)
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
