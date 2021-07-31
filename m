From: "kidonng" <kidonng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less: 581.2 -> 590
Date: Sat, 31 Jul 2021 00:03:38 +0000
Message-ID: <132081.c890259464@nixpkgs.nixlore.dev>
In-Reply-To: <132081@nixpkgs.nixlore.dev>
References: <132081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132081#issuecomment-890259464
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I guess the only notable change is that `lesskey` has been deprecated, but there shouldn't be any build failure.

EDIT: actually nevermind, it seems `lesskey` is still there.
