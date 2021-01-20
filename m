From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfcpu: 0.3.7 -> 0.3.8
Date: Wed, 20 Jan 2021 19:45:55 +0000
Message-ID: <110178.r572571064@nixpkgs.nixlore.dev>
In-Reply-To: <110178@nixpkgs.nixlore.dev>
References: <110178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110178#pullrequestreview-572571064
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/110178#issuecomment-763888292)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-110178]$ ./results/pdfcpu/bin/pdfcpu help
pdfcpu is a tool for PDF manipulation written in Go. 
	
Usage:
	
   pdfcpu command [arguments]
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
