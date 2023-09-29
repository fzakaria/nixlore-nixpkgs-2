From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bcachefs: 2023-06-28 -> 2023-09-22
Date: Fri, 29 Sep 2023 08:22:16 +0000
Message-ID: <256638.c1740500465@nixpkgs.nixlore.dev>
In-Reply-To: <256638@nixpkgs.nixlore.dev>
References: <256638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256638#issuecomment-1740500465
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Madouura @Mic92 @PedroHLC @RaitoBezarius 
```
(finished: cleanup, in 0.11 seconds)
kill vlan (pid 7)
/nix/store/33ja3bxl9ynjfqa3iqqxvhrymh9hawij-vm-test-run-installer-bcachefs-encrypted
/nix/store/4bspx6dxiirm6habw9sa17hnykkagfrz-vm-test-run-installer-bcachefs-multi
/nix/store/7x7r7qak0npwifz59bmkx92hvbmkdlfl-vm-test-run-installer-bcachefs-simple
/nix/store/3qh00xqppr5vjalwjvnfpdm9i5jjgdp3-vm-test-run-bcachefs
```

All tests are passing, and then rebased no new master.

It only took me 3 days (in 3, 2-3 hour sessions) to recompile everything 😩 

So I refuse to do that again on the new master (probably not a bad but it was compiling glibc).

Accepting donations for a faster CPU.
