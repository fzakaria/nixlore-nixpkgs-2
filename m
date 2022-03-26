From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findutils: move {locate,updatedb} to a separate $locate output
Date: Sat, 26 Mar 2022 15:28:05 +0000
Message-ID: <165492.r922327130@nixpkgs.nixlore.dev>
In-Reply-To: <165492@nixpkgs.nixlore.dev>
References: <165492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165492#pullrequestreview-922327130
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Moving to its own output is a good idea.  I think it would also make sense to change the NixOS default, but that could be a separate PR if you prefer.

Reviewed-by: alyssais <alyssais@users.noreply.github.com>
