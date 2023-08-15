From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psmisc: 23.5 -> 23.6
Date: Tue, 15 Aug 2023 08:06:07 +0000
Message-ID: <248592.c1678563721@nixpkgs.nixlore.dev>
In-Reply-To: <248592@nixpkgs.nixlore.dev>
References: <248592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248592#issuecomment-1678563721
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder what differs on your system from mine. Here are my systems where it works:

```
$ nix --version; uname -a
nix (Nix) 2.17.0
Linux nz 6.4.8 #1-NixOS SMP PREEMPT_DYNAMIC Thu Aug  3 08:26:15 UTC 2023 x86_64 GNU/Linux
```

```
$ nix --version; uname -a
nix (Nix) 2.14.1
Linux sk 6.2.7 #1-NixOS SMP PREEMPT_DYNAMIC Fri Mar 17 07:58:04 UTC 2023 x86_64 GNU/Linux
```
