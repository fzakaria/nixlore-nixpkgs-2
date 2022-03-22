From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitleaks: 8.4.0 -> 8.5.0
Date: Tue, 22 Mar 2022 07:59:26 +0000
Message-ID: <165214.r916794625@nixpkgs.nixlore.dev>
In-Reply-To: <165214@nixpkgs.nixlore.dev>
References: <165214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165214#pullrequestreview-916794625
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/165214#issuecomment-1074845868)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-165214]$ ./results/gitleaks/bin/gitleaks 
Gitleaks scans code, past or present, for secrets

Usage:
  gitleaks [command]
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
