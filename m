From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odhcpd: 0-unstable-2026-11-30 -> 0-unstable-2026-12-06
Date: Sun, 13 Dec 2026 03:18:59 +0000
Message-ID: <601456.c7665038195@nixpkgs.nixlore.dev>
In-Reply-To: <601456@nixpkgs.nixlore.dev>
References: <601456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601456#issuecomment-7665038195
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nixpkgs-merge-bot merge

One of the tests is slightly flaky - I ran it around 5 times it failed once. There's a race in it. I'll fix it in another PR, this one is fine to merge as is.
