From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: use libgcc from pkgsHostHost
Date: Sun, 22 Oct 2023 11:40:05 +0000
Message-ID: <259964.c1774070673@nixpkgs.nixlore.dev>
In-Reply-To: <259964@nixpkgs.nixlore.dev>
References: <259964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259964#issuecomment-1774070673
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you let me know the attrname you use as a reproducer test for this bug?

pkgsMusl.pkgsCross.gnu64.hello on x86_64-linux is a reproducer
