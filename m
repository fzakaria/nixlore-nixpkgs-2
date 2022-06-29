From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libv4l: fix build for non-glibc platforms
Date: Wed, 29 Jun 2022 13:17:30 +0000
Message-ID: <179556.c1169969261@nixpkgs.nixlore.dev>
In-Reply-To: <179556@nixpkgs.nixlore.dev>
References: <179556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179556#issuecomment-1169969261
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg failure is because pkgsMusl.iptables is broken.  I suppose I'll have to fix that first…
