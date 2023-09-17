From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-tools: don't mount /proc into `proot`
Date: Sun, 17 Sep 2023 08:48:26 +0000
Message-ID: <254517.c1722427446@nixpkgs.nixlore.dev>
In-Reply-To: <254517@nixpkgs.nixlore.dev>
References: <254517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254517#issuecomment-1722427446
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Can I get your review on this? This seems to solve an immediate problem. However, I don't know how get programs using system /proc working in the proot.
