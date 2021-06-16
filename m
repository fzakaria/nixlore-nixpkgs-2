From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: Respect nixpkgs Python package overrides instead of replacing them
Date: Wed, 16 Jun 2021 07:49:51 +0000
Message-ID: <104161.r684832762@nixpkgs.nixlore.dev>
In-Reply-To: <104161@nixpkgs.nixlore.dev>
References: <104161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104161#pullrequestreview-684832762
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about whether `packageOverrides` can be removed completely. Is the scenario that you have to override something in `defaultOverrides` likely to occur?
