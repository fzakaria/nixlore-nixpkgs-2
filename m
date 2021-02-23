From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clinfo: 3.0.20.11.20 -> 3.0.21.02.21
Date: Tue, 23 Feb 2021 23:06:01 +0000
Message-ID: <114138.r596877936@nixpkgs.nixlore.dev>
In-Reply-To: <114138@nixpkgs.nixlore.dev>
References: <114138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114138#pullrequestreview-596877936
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114138#issuecomment-784575998)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114138]$ ./results/clinfo/bin/clinfo -h
clinfo version 3.0.21.02.21
Display properties of all available OpenCL platforms and devices
Usage: clinfo [options ...]
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
