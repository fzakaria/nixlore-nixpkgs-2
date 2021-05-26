From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grype: 0.11.0 -> 0.12.1
Date: Wed, 26 May 2021 07:50:46 +0000
Message-ID: <124461.r668700965@nixpkgs.nixlore.dev>
In-Reply-To: <124461@nixpkgs.nixlore.dev>
References: <124461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124461#pullrequestreview-668700965
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/124461#issuecomment-848549646)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-124461]$ ./results/grype/bin/grype 
Error: 
Usage:
  grype [IMAGE] [flags]
  grype [command]
[...]           
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
