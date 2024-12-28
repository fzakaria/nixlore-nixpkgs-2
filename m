From: "why-not-try-calmer" <why-not-try-calmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hplipWithPlugin
Date: Sat, 28 Dec 2024 00:24:51 +0000
Message-ID: <217291.c2564114975@nixpkgs.nixlore.dev>
In-Reply-To: <217291@nixpkgs.nixlore.dev>
References: <217291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217291#issuecomment-2564114975
X-GitHub-Login: why-not-try-calmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too cannot build it, albeit for a different reason in all likelihood.
```
error: builder for '/nix/store/kj4x621ksfvkpaaqahalg8w8s1rqqpch-hplip-3.24.4.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/ib9b8ykv2rjj09p0pn46qnvknqxqg51n-cups-progs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qzg6fnwbq6j0xca56jx7k7z9vxzibhm5-cups-progs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zq9dwi9ppnsxj1gy09k1cfib3gp2xnjb-hwdb.bin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0mavj08g9f4jir8i5gwvki5mq182vim3-udev-rules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nd8rsdwn7xb43kq62djh24wvpwkmrc97-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8fzdjyi08q2sphgwfcyqalgj6k8hh8cw-nixos-system-nixos-gnome-25.05beta729082.634fd4680144.drv' failed to build
```
Using latest NixOS (channel: unstable).
