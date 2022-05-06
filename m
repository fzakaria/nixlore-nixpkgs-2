From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spirv-llvm-translator: fix duplicate makeFlags merge
Date: Fri, 06 May 2022 10:32:12 +0000
Message-ID: <171784.c1119477140@nixpkgs.nixlore.dev>
In-Reply-To: <171784@nixpkgs.nixlore.dev>
References: <171784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171784#issuecomment-1119477140
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg evals the base branch first so we can probably ignore those CI failures (example is #170193).
(Actually I guess staging is the correct branch, https://nixpk.gs/pr-tracker.html?pr=162603)

Edit: Merged as https://github.com/NixOS/nixpkgs/commit/5ee3e9f434e1cb1263c331e95d0b3d3bb384e3ec
