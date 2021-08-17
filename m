From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 4.0.2312.38-1 -> 4.1.2369.18-1
Date: Tue, 17 Aug 2021 12:51:52 +0000
Message-ID: <134425.c900270793@nixpkgs.nixlore.dev>
In-Reply-To: <134425@nixpkgs.nixlore.dev>
References: <134425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134425#issuecomment-900270793
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not work for me, locally, and also on a virtual machine.

``` console
$ result/bin/vivaldi
[46155:46155:0817/094641.875243:FATAL:double_fork_and_exec.cc(131)] execv /nix/store/8d6xzagf7nan5blg8a4iacf20li50yyi-vivaldi-4.1.2369.18-1/opt/vivaldi/crashpad_handler: No such file or directory (2)
```
