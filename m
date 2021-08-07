From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana-loki: 2.2.1 -> 2.3.0
Date: Sat, 07 Aug 2021 13:52:34 +0000
Message-ID: <133011.c894657827@nixpkgs.nixlore.dev>
In-Reply-To: <133011@nixpkgs.nixlore.dev>
References: <133011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133011#issuecomment-894657827
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marked as security, because of a vulnerability in cortex.

> Restrict path segments in TenantIDs (CVE-2021-36156 CVE-2021-36157).

And as the bot noted, this does not build at all.
