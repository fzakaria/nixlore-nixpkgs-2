From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] step-ca: 0.18.2 -> 0.19.0
Date: Sat, 07 May 2022 14:53:41 +0000
Message-ID: <171843.r965338608@nixpkgs.nixlore.dev>
In-Reply-To: <171843@nixpkgs.nixlore.dev>
References: <171843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171843#pullrequestreview-965338608
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/171843#issuecomment-1120221731)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-171843]$ ./results/step-ca/bin/step-ca 
NAME
      step-ca -- an online certificate authority for secure automated
      certificate management
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
