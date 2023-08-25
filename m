From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bespokesynth: update to latest commit
Date: Fri, 25 Aug 2023 15:07:17 +0000
Message-ID: <242698.r1595923384@nixpkgs.nixlore.dev>
In-Reply-To: <242698@nixpkgs.nixlore.dev>
References: <242698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242698#pullrequestreview-1595923384
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Ah sorry, seems I didn't review this too well…

In addition to the suggestion, can you make the commit title follow the [commit conventions](https://github.com/NixOS/nixpkgs/blob/63ad63874330a6cb946837a545e207183411891a/CONTRIBUTING.md#commit-conventions)? It should be:

`bespokesynth: 1.1.0 -> 1.2.0`

…if you still only want to bump to the next stable version, instead of an unstable commit.

Once it LGTM this time, I'll try to find someone with merge permissions to get this in.
