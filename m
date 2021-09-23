From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashate: 2.0.0 -> 2.1.0
Date: Thu, 23 Sep 2021 06:17:30 +0000
Message-ID: <139083.r761622180@nixpkgs.nixlore.dev>
In-Reply-To: <139083@nixpkgs.nixlore.dev>
References: <139083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139083#pullrequestreview-761622180
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/139083#issuecomment-925533038)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-139083]$ ./results/bashate/bin/bashate 
usage: bashate [-h] [-i IGNORE] [-w WARN] [-e ERROR] [--max-line-length MAX_LINE_LENGTH] [-v] [--version] [-s] [file ...]
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
