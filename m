From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ETH2 Validator node support
Date: Fri, 26 Feb 2021 22:06:53 +0000
Message-ID: <106063.c786918837@nixpkgs.nixlore.dev>
In-Reply-To: <106063@nixpkgs.nixlore.dev>
References: <106063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106063#issuecomment-786918837
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the rust update is intentional please move it into another PR.

The rust update is required for lighthouse 1.1.3 to build. It's taken from https://github.com/NixOS/nixpkgs/pull/112792

I think at this point it makes no sense yet to review this PR in to much detail. I will probaly split up the different pieces into separate PRs.
