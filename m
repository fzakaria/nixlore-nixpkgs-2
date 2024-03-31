From: "t-gebauer" <t-gebauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjfx: fix withWebKit
Date: Sun, 31 Mar 2024 13:49:26 +0000
Message-ID: <222971.c2028750499@nixpkgs.nixlore.dev>
In-Reply-To: <222971@nixpkgs.nixlore.dev>
References: <222971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222971#issuecomment-2028750499
X-GitHub-Login: t-gebauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that openjfx17 was fixed last year: https://github.com/NixOS/nixpkgs/commit/cf69135539e3388badf036dc30952a1f82bac2d5 (and https://github.com/NixOS/nixpkgs/commit/d9dacad8a3cae75a319e176ffe462983747312b4 ?)
I think the best way to continue would be to apply the same fix for the other versions instead of my bash script.
