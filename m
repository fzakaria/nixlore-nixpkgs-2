From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidStudioPackages: add update script
Date: Sat, 23 Jul 2022 19:26:59 +0000
Message-ID: <182128.r1048563696@nixpkgs.nixlore.dev>
In-Reply-To: <182128@nixpkgs.nixlore.dev>
References: <182128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182128#pullrequestreview-1048563696
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

My main issue with this is that all of the formatting changes make it very hard to see the main change to the derivation (adding `passthru.updateScript`). Do you mind reverting them?
