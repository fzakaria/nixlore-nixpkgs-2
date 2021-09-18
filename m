From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] linuxPackages.bcc: fix build
Date: Sat, 18 Sep 2021 23:11:52 +0000
Message-ID: <138465.c922386841@nixpkgs.nixlore.dev>
In-Reply-To: <138465@nixpkgs.nixlore.dev>
References: <138465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138465#issuecomment-922386841
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138465` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxKernel.packages.linux_latest_libre.bcc
- linuxKernel.packages.linux_latest_libre.bpftrace
- linuxKernel.packages.linux_latest_libre.oci-seccomp-bpf-hook
- linuxKernel.packages.linux_libre.bcc
- linuxKernel.packages.linux_libre.bpftrace
- linuxKernel.packages.linux_libre.oci-seccomp-bpf-hook

  45 packages built:

- linuxKernel.packages.linux_4_14.bcc
- linuxKernel.packages.linux_4_14.bpftrace
- linuxKernel.packages.linux_4_14_hardened.bcc
- linuxKernel.packages.linux_4_14_hardened.bpftrace
- linuxKernel.packages.linux_4_19.bcc
- linuxKernel.packages.linux_4_19.bpftrace
- linuxKernel.packages.linux_4_19_hardened.bcc
- linuxKernel.packages.linux_4_19_hardened.bpftrace
- linuxKernel.packages.linux_4_4.bcc
- linuxKernel.packages.linux_4_4.bpftrace
- linuxKernel.packages.linux_4_9.bcc
- linuxKernel.packages.linux_4_9.bpftrace
- linuxKernel.packages.linux_5_10.bcc
- linuxKernel.packages.linux_5_10.bpftrace
- linuxKernel.packages.linux_5_10.oci-seccomp-bpf-hook
- linuxKernel.packages.linux_hardened.bcc (linuxKernel.packages.linux_5_10_hardened.bcc)
- linuxKernel.packages.linux_hardened.bpftrace (linuxKernel.packages.linux_5_10_hardened.bpftrace)
- linuxKernel.packages.linux_hardened.oci-seccomp-bpf-hook (linuxKernel.packages.linux_5_10_hardened.oci-seccomp-bpf-hook)
- linuxKernel.packages.linux_5_13.bcc
- linuxKernel.packages.linux_5_13.bpftrace
- linuxKernel.packages.linux_5_13.oci-seccomp-bpf-hook
- linuxKernel.packages.linux_5_13_hardened.bcc
- linuxKernel.packages.linux_5_13_hardened.bpftrace
- linuxKernel.packages.linux_5_13_hardened.oci-seccomp-bpf-hook
- linuxKernel.packages.linux_5_14.bcc
- linuxKernel.packages.linux_5_14.bpftrace
- linuxKernel.packages.linux_5_14.oci-seccomp-bpf-hook
- linuxKernel.packages.linux_5_4.bcc
- linuxKernel.packages.linux_5_4.bpftrace
- linuxKernel.packages.linux_5_4.oci-seccomp-bpf-hook
- linuxKernel.packages.linux_5_4_hardened.bcc
- linuxKernel.packages.linux_5_4_hardened.bpftrace
- linuxKernel.packages.linux_5_4_hardened.oci-seccomp-bpf-hook
- linuxKernel.packages.linux_lqx.bcc
- linuxKernel.packages.linux_lqx.bpftrace
- linuxKernel.packages.linux_lqx.oci-seccomp-bpf-hook
- linuxKernel.packages.linux_testing_bcachefs.bcc
- linuxKernel.packages.linux_testing_bcachefs.bpftrace
- linuxKernel.packages.linux_testing_bcachefs.oci-seccomp-bpf-hook
- linuxKernel.packages.linux_xanmod.bcc
- linuxKernel.packages.linux_xanmod.bpftrace
- linuxKernel.packages.linux_xanmod.oci-seccomp-bpf-hook
- linuxKernel.packages.linux_zen.bcc
- linuxKernel.packages.linux_zen.bpftrace
- linuxKernel.packages.linux_zen.oci-seccomp-bpf-hook
