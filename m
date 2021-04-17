From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macchina: init at 0.6.9
Date: Sat, 17 Apr 2021 21:10:55 +0000
Message-ID: <119736.r638275337@nixpkgs.nixlore.dev>
In-Reply-To: <119736@nixpkgs.nixlore.dev>
References: <119736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119736#pullrequestreview-638275337
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package built (see )https://github.com/NixOS/nixpkgs/pull/119736#issuecomment-821887201
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-119736]$ ./results/macchina/bin/macchina 
                                                                                                                                                 
          _nnnn_          ╭ System Information ────────────────────────────────────────────╮                                                     
         dbMGGMbb         │                                                                │                                                     
        dbbbbbbbdb        │ Host      —  fabaff@nixos-testing                              │                                                     
        d (@)(@) Mb       │ Machine   —  QEMU Standard PC (Q35 + ICH9, 2009) pc-q35-5.1    │                                                     
        d  ____  db       │ Kernel    —  Linux 5.10.27                                     │                                                     
       dp \'__'/ qzb      │ Distro    —  NixOS 21.05pre281004.3d1a7716d7f                  │ 
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
