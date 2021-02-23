From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash: 1.4.0 -> 1.4.1
Date: Tue, 23 Feb 2021 09:49:31 +0000
Message-ID: <114055.r596154538@nixpkgs.nixlore.dev>
In-Reply-To: <114055@nixpkgs.nixlore.dev>
References: <114055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114055#pullrequestreview-596154538
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114055#issuecomment-784043051)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114055]$ ./results/clash/bin/clash
INFO[0000] Can't find config, create a initial config file 
INFO[0000] Can't find MMDB, start download              
INFO[0000] HTTP proxy listening at: 127.0.0.1:7890      
^C
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
