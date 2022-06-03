From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang won't build for bpf target
Date: Fri, 03 Jun 2022 18:05:17 +0000
Message-ID: <176128.c1146228975@nixpkgs.nixlore.dev>
In-Reply-To: <176128@nixpkgs.nixlore.dev>
References: <176128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176128#issuecomment-1146228975
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

would something as simple as ensuring `-target ...` goes into `extraBefore` be ok?
