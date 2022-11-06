From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf: make libbpf_1 the default libbpf
Date: Sun, 06 Nov 2022 09:41:44 +0000
Message-ID: <199830.c1304758964@nixpkgs.nixlore.dev>
In-Reply-To: <199830@nixpkgs.nixlore.dev>
References: <199830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199830#issuecomment-1304758964
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the way you based this PR, systemd won't build (on head commit of the PR) and thus many other packages can't be built.
