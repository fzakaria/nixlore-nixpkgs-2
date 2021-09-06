From: "414owen" <414owen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macchina: 1.0.0 -> 1.1.3
Date: Mon, 06 Sep 2021 11:46:13 +0000
Message-ID: <136886.c913583783@nixpkgs.nixlore.dev>
In-Reply-To: <136886@nixpkgs.nixlore.dev>
References: <136886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136886#issuecomment-913583783
X-GitHub-Login: 414owen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build result works:


```
./result/bin/macchina

        a8888b.         ╭ Hydrogen ──────────────────────────────────────────────────╮
       d888888b.        │ Host        -  owen@symdesk                                │
       8P"YP"Y88        │ Machine     -  System manufacturer Product Name Version    │
       8|o||o|88        │ Kernel      -  Linux 5.13.13-arch1-1                       │
       8'    .88        │ Distro      -  Arch Linux                                  │
...
```

This update fixed a critical bug: https://github.com/Macchina-CLI/macchina/issues/131
