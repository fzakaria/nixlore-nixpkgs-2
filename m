From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pytorch-metric-learning: 1.7.2 -> 2.0.0
Date: Thu, 02 Feb 2023 21:32:38 +0000
Message-ID: <214252.c1414401928@nixpkgs.nixlore.dev>
In-Reply-To: <214252@nixpkgs.nixlore.dev>
References: <214252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214252#issuecomment-1414401928
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build is failing on aarch64-linux but this was already this case.  (It was broken but is now building on aarch64-darwin.)  I can fix this in a separate PR or someone can push to this PR.

Otherwise LGTM.
