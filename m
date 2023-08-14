From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/install-tools: Add manpages to packages instead of seperating them
Date: Mon, 14 Aug 2023 22:29:25 +0000
Message-ID: <248701.r1577677313@nixpkgs.nixlore.dev>
In-Reply-To: <248701@nixpkgs.nixlore.dev>
References: <248701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248701#pullrequestreview-1577677313
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Done a proofreading. Feel free to commit what you agree with.
- Tested in a VM
  - `man <tool>`
  - `man configuration.nix`
- Confirmed that we don't seem to have html pages for the nixos-* commands yet. Let's not do that in this pr.

:rocket: Can be merged when suggestions have been considered.

Reviewed-by: roberth <roberth@users.noreply.github.com>
