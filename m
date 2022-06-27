From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixosTests.virtualbox: fix
Date: Mon, 27 Jun 2022 07:48:01 +0000
Message-ID: <179235.c1167004104@nixpkgs.nixlore.dev>
In-Reply-To: <179235@nixpkgs.nixlore.dev>
References: <179235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179235#issuecomment-1167004104
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the AMD machine I tried it on, it just times out.  But that machine is stuck on an ancient kernel, and I'm not able to update it, so plausibly it's just some old kernel bug that was since fixed.  I'll update the QEMU options.
