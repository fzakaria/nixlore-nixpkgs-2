From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jrnl: 2.7 -> 2.7.1
Date: Sun, 14 Mar 2021 12:11:55 +0000
Message-ID: <116285.r611689117@nixpkgs.nixlore.dev>
In-Reply-To: <116285@nixpkgs.nixlore.dev>
References: <116285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116285#pullrequestreview-611689117
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116285#issuecomment-798896057)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-116285]$ ./results/jrnl/bin/jrnl
Path to your journal file (leave blank for /home/nix-pkgs/.local/share/jrnl/journal.txt): 
Do you want to encrypt your journal? You can always change this later [y/N] n
[Journal 'default' created at /home/nix-pkgs/.local/share/jrnl/journal.txt]
[Entry added to default journal]
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
