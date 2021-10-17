From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntpd needs clock_adjtime in seccomp.patch
Date: Sun, 17 Oct 2021 04:57:45 +0000
Message-ID: <140996.c945049941@nixpkgs.nixlore.dev>
In-Reply-To: <140996@nixpkgs.nixlore.dev>
References: <140996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140996#issuecomment-945049941
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fedora didn't have it enabled either back when they used ntp (they've switched to ntpsec)

https://src.fedoraproject.org/rpms/ntp/c/5218c8fa8223991d359c5171a33fc9096fc53a1e?branch=rawhide
