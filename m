From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabnine: fix build
Date: Thu, 01 Oct 2020 19:14:33 +0000
Message-ID: <99312.c702342906@nixpkgs.nixlore.dev>
In-Reply-To: <99312@nixpkgs.nixlore.dev>
References: <99312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99312#issuecomment-702342906
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ls -l $(realpath ./result/bin/TabNine)
.r--r--r-- 15M root 31 Dec  1969 /nix/store/0l29blcimkb75b87r1xqlri6sqba198p-TabNine
```
