From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sssd_be crashes in 22.11
Date: Mon, 02 Jan 2023 19:15:37 +0000
Message-ID: <205859.c1369158601@nixpkgs.nixlore.dev>
In-Reply-To: <205859@nixpkgs.nixlore.dev>
References: <205859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205859#issuecomment-1369158601
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@illustris https://github.com/NixOS/nixpkgs/pull/208790 is the PR for the backport of the fixes to 22.11. I'm currently building this for my machine affected by https://github.com/NixOS/nixpkgs/issues/204993. Once I can confirm that the issue (which I believe to be a duplicate of this one) is resolved, I'll also prepare the same PR against master.
