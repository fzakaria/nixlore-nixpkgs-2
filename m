From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oci-seccomp-bpf-hook does not work at runtime
Date: Mon, 24 Aug 2020 05:59:24 +0000
Message-ID: <96111.c678920486@nixpkgs.nixlore.dev>
In-Reply-To: <96111@nixpkgs.nixlore.dev>
References: <96111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96111#issuecomment-678920486
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we set the flags at build time so we don't need a wrapper?

Yes I think by injecting a global variable.
