From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bookstack: Improve configuration handling and fix issues
Date: Mon, 17 Jan 2022 14:19:49 +0000
Message-ID: <154564.c1014595285@nixpkgs.nixlore.dev>
In-Reply-To: <154564@nixpkgs.nixlore.dev>
References: <154564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154564#issuecomment-1014595285
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that the script was missing `set -euo pipefail`, so I added that too.
