From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kexec-tools fails to cross-compile for powerpc64
Date: Thu, 30 Jun 2022 21:40:46 +0000
Message-ID: <179714.c1171704727@nixpkgs.nixlore.dev>
In-Reply-To: <179714@nixpkgs.nixlore.dev>
References: <179714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179714#issuecomment-1171704727
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: switching the ppc64 ABI to ELFv1 makes the NSS build fail.
