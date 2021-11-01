From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: use qemu_kvm
Date: Mon, 01 Nov 2021 14:58:17 +0000
Message-ID: <144106.r794305791@nixpkgs.nixlore.dev>
In-Reply-To: <144106@nixpkgs.nixlore.dev>
References: <144106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144106#pullrequestreview-794305791
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> this module doesn't support running a VM for one architecture from another architecture

True, though it would be useful to run, say, an aarch64 NixOS test from x84_64.
I'm not sure how difficult it will be, but it's worth exploring this.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
