From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] docker, podman, etc: enable nixosTests on aarch64-linux
Date: Fri, 14 Oct 2022 23:27:12 +0000
Message-ID: <194694.c1279588804@nixpkgs.nixlore.dev>
In-Reply-To: <194694@nixpkgs.nixlore.dev>
References: <194694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194694#issuecomment-1279588804
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test cfssl cri-o docker docker-rootless oci-containers.docker oci-containers.podman podman podman-dnsname podman-tls-ghostunnel traefik
