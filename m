From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] nats-server: add patch for CVE-2022-26652
Date: Mon, 14 Mar 2022 00:30:59 +0000
Message-ID: <164009.c1066220604@nixpkgs.nixlore.dev>
In-Reply-To: <164009@nixpkgs.nixlore.dev>
References: <164009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164009#issuecomment-1066220604
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Time to decide what we do about `nats-streaming-server`. Either we add `knownVulnerabilities` or we backport some releases.
