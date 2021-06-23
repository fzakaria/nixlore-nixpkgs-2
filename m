From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdu: 5.1.0 -> 5.1.1
Date: Wed, 23 Jun 2021 07:16:09 +0000
Message-ID: <127810.r690290907@nixpkgs.nixlore.dev>
In-Reply-To: <127810@nixpkgs.nixlore.dev>
References: <127810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127810#pullrequestreview-690290907
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/127810#issuecomment-866585495)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-127810]$ ./results/gdu/bin/gdu -v
Version:	 5.1.1
[...]
```

Change looks good to me. TUI works. 

Good to know that the aarch failure is fixed.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
