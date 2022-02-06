From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_17-bin: add support for aarch64-darwin
Date: Sun, 06 Feb 2022 21:59:49 +0000
Message-ID: <152840.c1030923154@nixpkgs.nixlore.dev>
In-Reply-To: <152840@nixpkgs.nixlore.dev>
References: <152840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152840#issuecomment-1030923154
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben Upstream still hasn't moved aarch64-linux out of tier 3 AFAIK, so I think the PR is stalled until there's some update on that front. If someone would like to champion this PR regardless of the upstream status, I'd support it but I don't know that I personally would trust running Julia on aarch64-darwin until its support status is changed.
