From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxmark3-rrg: update 4.16191 -> 4.16717
Date: Wed, 28 Jun 2023 01:06:29 +0000
Message-ID: <239919.r1502062173@nixpkgs.nixlore.dev>
In-Reply-To: <239919@nixpkgs.nixlore.dev>
References: <239919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239919#pullrequestreview-1502062173
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tested on `aarch64-darwin` with a PM3 Easy. The `whereami` library seems to be broken on darwin at the moment and that required patching (can be a separate PR) but everything else works great :+1:
