From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bettercap: 2.29 -> 2.30
Date: Sat, 13 Mar 2021 22:19:40 +0000
Message-ID: <116127.r611642318@nixpkgs.nixlore.dev>
In-Reply-To: <116127@nixpkgs.nixlore.dev>
References: <116127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116127#pullrequestreview-611642318
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116127#issuecomment-798794004)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-116127]$ sudo ./results/bettercap/bin/bettercap 
bettercap v2.30 (built for linux amd64 with go1.16) [type 'help' for a list of commands]

192.168.132.1/24 > 192.168.131.117  »
[...]
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
