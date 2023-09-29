From: "tc-kaluza" <tc-kaluza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] insulator2: init at 2.12.2
Date: Fri, 29 Sep 2023 15:23:35 +0000
Message-ID: <256675.c1741065091@nixpkgs.nixlore.dev>
In-Reply-To: <256675@nixpkgs.nixlore.dev>
References: <256675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256675#issuecomment-1741065091
X-GitHub-Login: tc-kaluza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cafkafk 
> This seems to fail for me.
> 
> `nix build -L ./#insulator2`

Unfortunately, I'm not able to replicate this. I've tried building it locally and it succeeded without any issues. Is there a recommended way of debugging these sorts of problems?

FYI my `uname -a` output if that helps
`Linux nixos 6.5.1 #1-NixOS SMP PREEMPT_DYNAMIC Sat Sep  2 07:13:30 UTC 2023 x86_64 GNU/Linux`
