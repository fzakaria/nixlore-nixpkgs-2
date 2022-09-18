From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: 5.42 -> 5.43
Date: Sun, 18 Sep 2022 16:06:58 +0000
Message-ID: <191228.c1250338856@nixpkgs.nixlore.dev>
In-Reply-To: <191228@nixpkgs.nixlore.dev>
References: <191228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191228#issuecomment-1250338856
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsMusl.file` fails to build since this change due to a test failure. [Upstream bug report](https://bugs.astron.com/view.php?id=382)
