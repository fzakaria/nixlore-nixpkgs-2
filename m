From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.11] libaom: 3.15.2 -> 3.15.3
Date: Sun, 13 Dec 2026 20:05:00 +0000
Message-ID: <600135.r6321914898@nixpkgs.nixlore.dev>
In-Reply-To: <600135@nixpkgs.nixlore.dev>
References: <600135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600135#pullrequestreview-6321914898
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

on relevant merge base, `libaom` builds on all three major platforms and `libaom.tests` looks fine on x86_64-linux. as in original pr, diff is tiny, this should be Fine™.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
