From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Tue, 29 Aug 2023 14:36:16 +0000
Message-ID: <250885.r1600602836@nixpkgs.nixlore.dev>
In-Reply-To: <250885@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#pullrequestreview-1600602836
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We looked at this together in the meeting today with the NAT (except @roberth) and fixed some last things including:
- Making it work on Darwin (thanks @YorikSar, @whentze, @tomberek)
- Fix the CODEOWNERS file
- Minor change to the Hydra jobset spec (thanks @Artturin)

There was general approval to merge it, so let's go :rocket:
