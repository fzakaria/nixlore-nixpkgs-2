From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.38.109 -> 1.38.111
Date: Wed, 04 May 2022 18:29:39 +0000
Message-ID: <171472.c1117669461@nixpkgs.nixlore.dev>
In-Reply-To: <171472@nixpkgs.nixlore.dev>
References: <171472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171472#issuecomment-1117669461
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a PR (https://github.com/NixOS/nixpkgs/pull/171561) that has both the update and fix that seem to work for @alexjp – would be nice to merge it instead, as it will make the GPU acceleration work for both X and Wayland for 22.05. I'm just waiting for final confirmation that it indeed works the same as his local fix.
