From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdu: 4.9.1 -> 4.10.0
Date: Sat, 10 Apr 2021 10:05:16 +0000
Message-ID: <118999.r632907835@nixpkgs.nixlore.dev>
In-Reply-To: <118999@nixpkgs.nixlore.dev>
References: <118999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118999#pullrequestreview-632907835
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/118999#issuecomment-817111387)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-118999]$ ./results/gdu/bin/gdu -v
Max cores set to 4
Version:         4.10.0
Built time:      
Built user:  
```

Change looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
