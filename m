From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: Fix a segfault when undefining a domain
Date: Sat, 19 Mar 2022 23:21:43 +0000
Message-ID: <164907.c1073128972@nixpkgs.nixlore.dev>
In-Reply-To: <164907@nixpkgs.nixlore.dev>
References: <164907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164907#issuecomment-1073128972
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the fix was already there but was removed during refactor: https://github.com/NixOS/nixpkgs/commit/075de1bb2d7b41a26399ec84d48fae1dacb70121 ?
