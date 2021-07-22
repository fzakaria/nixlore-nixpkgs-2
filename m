From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-md2man: 2.0.0 -> 2.0.1
Date: Thu, 22 Jul 2021 17:25:52 +0000
Message-ID: <130939.r713050762@nixpkgs.nixlore.dev>
In-Reply-To: <130939@nixpkgs.nixlore.dev>
References: <130939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130939#pullrequestreview-713050762
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 130939 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)  2 packages marked as broken and skipped:

- linuxPackages-libre.oci-seccomp-bpf-hook
- linuxPackages_latest-libre.oci-seccomp-bpf-hook    41 packages built:

- brillo
- buildah
- buildah-unwrapped
- charliecloud
- containerd
- cri-o
- crun
- docker (docker-edge ,docker_20_10)
- docker-client
- docker-gc
- fn-cli
- go-md2man
- grype
- hercules-ci-agent
- ignite
- k3s
- linuxPackages.oci-seccomp-bpf-hook (linuxPackages_5_10.oci-seccomp-bpf-hook)
- linuxPackages_5_12.oci-seccomp-bpf-hook
- linuxPackages_5_13.oci-seccomp-bpf-hook (linuxPackages_latest.oci-seccomp-bpf-hook)
- linuxPackages_5_4.oci-seccomp-bpf-hook
- linuxPackages_hardened.oci-seccomp-bpf-hook
- linuxPackages_latest_hardened.oci-seccomp-bpf-hook
- linuxPackages_lqx.oci-seccomp-bpf-hook
- linuxPackages_testing_bcachefs.oci-seccomp-bpf-hook
- linuxPackages_xanmod.oci-seccomp-bpf-hook
- linuxPackages_zen.oci-seccomp-bpf-hook
- nix-prefetch-docker
- nvidia-docker
- nvidia-podman
- out-of-tree
- pipework
- podman
- podman-unwrapped
- python38Packages.jupyter-repo2docker
- python39Packages.jupyter-repo2docker
- runc
- skopeo
- teensy-loader-cli
- umoci
- vgrep
- zfs-prune-snapshots

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
