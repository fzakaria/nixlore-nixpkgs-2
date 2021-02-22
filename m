From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmd: 6.30.0 -> 6.31.0
Date: Mon, 22 Feb 2021 11:48:46 +0000
Message-ID: <113990.r595268208@nixpkgs.nixlore.dev>
In-Reply-To: <113990@nixpkgs.nixlore.dev>
References: <113990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113990#pullrequestreview-595268208
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't seem to work out-of-box:

```bash
...ew/pr-113990]$ ./results/pmd/bin/.run.sh-wrapped .
. is NOT a valid application name, valid options are:pmd, cpd, cpdgui, designer, bgastviewer, designerold, ast-dump
./results/pmd/bin/.run.sh-wrapped: line 221: java: command not found
```
