From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: create options for smaller derivation
Date: Tue, 06 Oct 2020 17:47:27 +0000
Message-ID: <98998.r503213928@nixpkgs.nixlore.dev>
In-Reply-To: <98998@nixpkgs.nixlore.dev>
References: <98998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98998#pullrequestreview-503213928
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm not familiar with all our recent systemd decisions. But this PR makes sense to me, and I'm eager to try out homed in the one that depends on it.

@Kloenk says the ofborg failure doesn't reproduce locally, so I suspect this is due to ofborg merging a broken master/staging.

Reviewed-by: Ericson2314 <Ericson2314@users.noreply.github.com>
