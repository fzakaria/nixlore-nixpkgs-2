From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: 7.1.0 -> 7.1.1
Date: Wed, 20 Jan 2021 21:22:39 +0000
Message-ID: <110208.r572661034@nixpkgs.nixlore.dev>
In-Reply-To: <110208@nixpkgs.nixlore.dev>
References: <110208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110208#pullrequestreview-572661034
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/110208#issuecomment-763907937)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-110208]$ ./results/powershell/bin/pwsh
PowerShell 7.1.1
Copyright (c) Microsoft Corporation.

https://aka.ms/powershell
Type 'help' to get help.

PS /home/cdcdcd/.cache/nixpkgs-review/pr-110208> 
```

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
