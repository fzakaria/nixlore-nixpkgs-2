From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: fix extensions when using a musl toolchain
Date: Thu, 21 Jan 2021 23:50:46 +0000
Message-ID: <110293.r573829418@nixpkgs.nixlore.dev>
In-Reply-To: <110293@nixpkgs.nixlore.dev>
References: <110293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110293#pullrequestreview-573829418
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Haven't tested, but looks reasonable to me. One minor suggestion would be to change the variable from `fakeAbiName` to `pythonAbiName`.

Reviewed-by: lopsided98 <lopsided98@users.noreply.github.com>
