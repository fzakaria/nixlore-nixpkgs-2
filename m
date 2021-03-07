From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes: 1.19.5 -> 1.20.4 (dockerd -> containerd)
Date: Sun, 07 Mar 2021 12:56:28 +0000
Message-ID: <114737.c792274837@nixpkgs.nixlore.dev>
In-Reply-To: <114737@nixpkgs.nixlore.dev>
References: <114737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114737#issuecomment-792274837
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For informative purposes only: `kustomize` is going to land soon as part of `kubectl` with https://github.com/kubernetes/kubernetes/pull/98946

We should try to get this change into packages before next NixOS release.
