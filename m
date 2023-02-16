From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add joerdav
Date: Thu, 16 Feb 2023 11:58:10 +0000
Message-ID: <216632.r1301294088@nixpkgs.nixlore.dev>
In-Reply-To: <216632@nixpkgs.nixlore.dev>
References: <216632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216632#pullrequestreview-1301294088
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You typically add yourself as a maintainer in the same PR as creating a new package or updating a package. Adding yourself to the maintainer-list without adding yourself in the meta.maintainers field of a package/module has no effect.
