From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf 0.7.0 -> 0.8.0, bpftrace: 0.14.1 -> 0.15.0
Date: Thu, 09 Jun 2022 21:48:25 +0000
Message-ID: <175467.c1151657430@nixpkgs.nixlore.dev>
In-Reply-To: <175467@nixpkgs.nixlore.dev>
References: <175467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175467#issuecomment-1151657430
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've thrown in libbpf update in the mix and tested bpftrace/bcc manually as well.

Once again I don't think this should be tied to the kernel update (aarch64 failure) as there's another PR for it
