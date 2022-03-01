From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] invidious: unstable-2021-11-08 -> unstable-2022-03-16
Date: Tue, 01 Mar 2022 20:34:37 +0000
Message-ID: <150898.r896784280@nixpkgs.nixlore.dev>
In-Reply-To: <150898@nixpkgs.nixlore.dev>
References: <150898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150898#pullrequestreview-896784280
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In addition to the below comments, I feel like the update script would be much less hacky if the versions and hashes were stored in JSON files, which are then imported from Nix, instead of Nix directly.
