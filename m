From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `libseccomp` tests fail on `armv7l-linux`
Date: Sat, 29 Oct 2022 19:29:03 +0000
Message-ID: <198515.c1295946774@nixpkgs.nixlore.dev>
In-Reply-To: <198515@nixpkgs.nixlore.dev>
References: <198515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198515#issuecomment-1295946774
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related discussion here: https://github.com/seccomp/libseccomp/pull/197#issuecomment-590927629 However, the kernel I'm running (the NixOS default) does have `CONFIG_SECCOMP_FILTER=y`.
