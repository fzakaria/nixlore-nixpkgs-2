From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-leap: update to edaa634
Date: Wed, 25 Oct 2023 09:34:09 +0000
Message-ID: <260026.c1778878868@nixpkgs.nixlore.dev>
In-Reply-To: <260026@nixpkgs.nixlore.dev>
References: <260026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260026#issuecomment-1778878868
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not unheard of in nixpkgs to have alternative versions for packages under heavy development — one stable and one unstable.  Maybe if we want to allow this level of churn we should package it alongside the more stable version, though I suspect it will create some noise in PRs.
