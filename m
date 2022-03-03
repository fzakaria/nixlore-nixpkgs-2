From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes: only build on linux
Date: Thu, 03 Mar 2022 18:00:13 +0000
Message-ID: <160241.c1058329383@nixpkgs.nixlore.dev>
In-Reply-To: <160241@nixpkgs.nixlore.dev>
References: <160241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160241#issuecomment-1058329383
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that after this PR the entire kubernetes distribution is no longer present in `cache.nixos.org`. Could that have been a consequence of this change? How do we make it build again so that it's cached?
