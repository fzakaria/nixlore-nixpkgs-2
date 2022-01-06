From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable X86_SGX{_KVM} on x86_64 only
Date: Thu, 06 Jan 2022 10:31:45 +0000
Message-ID: <153525.c1006456252@nixpkgs.nixlore.dev>
In-Reply-To: <153525@nixpkgs.nixlore.dev>
References: <153525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153525#issuecomment-1006456252
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For reference, 5.15 still won't build on i686 for me, with some modules throwing
> 
> > Failed to parse base BTF 'vmlinux': -22

Why do you we still build i686 kernel?
