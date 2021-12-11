From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkmate: 0.4.6 -> 0.5.1
Date: Sat, 11 Dec 2021 09:04:37 +0000
Message-ID: <148928.r829514920@nixpkgs.nixlore.dev>
In-Reply-To: <148928@nixpkgs.nixlore.dev>
References: <148928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148928#pullrequestreview-829514920
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/148928#issuecomment-991561913)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-148928]$ ./results/checkmate/bin/checkmate 
checkmate provides security analysis for your software and configuration files associated with the software
	
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
