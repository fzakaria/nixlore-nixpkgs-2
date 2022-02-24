From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclei: 2.6.1 -> 2.6.2
Date: Thu, 24 Feb 2022 18:00:17 +0000
Message-ID: <161673.r892799146@nixpkgs.nixlore.dev>
In-Reply-To: <161673@nixpkgs.nixlore.dev>
References: <161673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161673#pullrequestreview-892799146
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/161673#issuecomment-1050101744)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-161673]$ ./results/nuclei/bin/nuclei -h
Nuclei is a fast, template based vulnerability scanner focusing
on extensive configurability, massive extensibility and ease of use.
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
