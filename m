From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newlib: fix build of nano variant on non-ARM architectures
Date: Wed, 08 Nov 2023 23:15:37 +0000
Message-ID: <239561.c1802876122@nixpkgs.nixlore.dev>
In-Reply-To: <239561@nixpkgs.nixlore.dev>
References: <239561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239561#issuecomment-1802876122
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nmeum @sternenseemann can you comment on https://github.com/NixOS/nixpkgs/pull/266268 ?

It asserts that this PR broke `newlib` on all platforms except `*-*-none`.
