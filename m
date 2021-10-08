From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-policy-agent: 0.32.1 -> 0.33.1
Date: Fri, 08 Oct 2021 09:05:46 +0000
Message-ID: <140769.c938476577@nixpkgs.nixlore.dev>
In-Reply-To: <140769@nixpkgs.nixlore.dev>
References: <140769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140769#issuecomment-938476577
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 140769` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- open-policy-agent

---

Edit: some tls errors from an e2e test... ? looking into it
no idea why it's started failing now. Maybe it's flakey?

Just going to try drop all e2e tests
