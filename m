From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: add `--add-post-flags arg`
Date: Mon, 30 May 2022 21:11:23 +0000
Message-ID: <131170.c1141478991@nixpkgs.nixlore.dev>
In-Reply-To: <131170@nixpkgs.nixlore.dev>
References: <131170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131170#issuecomment-1141478991
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't aware of this PR and implemented this in https://github.com/NixOS/nixpkgs/pull/172769 for both `makeWrapper` and `makeBinaryWrapper`, with tests for both, under the name `--append-flags`.
