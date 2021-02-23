From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpytop: 1.0.62 -> 1.0.63
Date: Tue, 23 Feb 2021 18:22:19 +0000
Message-ID: <114145.r596661648@nixpkgs.nixlore.dev>
In-Reply-To: <114145@nixpkgs.nixlore.dev>
References: <114145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114145#pullrequestreview-596661648
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114145#issuecomment-784410881)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114145]$ ./results/bpytop/bin/bpytop -v
bpytop version: 1.0.63
psutil version: 5.8.0    
^C
```

Looks good to me. UI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
