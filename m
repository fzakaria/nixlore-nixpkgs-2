From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: x2goclient segfaults when trying to connect
Date: Mon, 07 Mar 2022 09:29:25 +0000
Message-ID: <163122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163122
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
x2goclient segfaults when trying to connect to a client

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open x2goclient
2. try to open a connection with it
3. segfaults

### Expected behavior
A connection is established

### Additional context

[Core dump](https://e1.pcloud.link/publink/show?code=XZSEVHZmDBkGuGXaybAtYUSxcIppkKey5VX)

### Notify maintainers
@mkg20001

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.8, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - nixpkgs: `/nix/store/531v6sf2db04x3xqphfkh7zg2dgw135k-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163122
