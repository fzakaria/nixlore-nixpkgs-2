From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows: check NixOS/Nixpkgs manual builds for PRs to stable
Date: Sat, 01 Apr 2023 00:10:45 +0000
Message-ID: <224148.c1492748562@nixpkgs.nixlore.dev>
In-Reply-To: <224148@nixpkgs.nixlore.dev>
References: <224148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224148#issuecomment-1492748562
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People see it on their manual backport PRs and expect the same thing on the automated PRs.

A better solution is move both of the manual builds (nixpkgs/nixos) to ofborg.
