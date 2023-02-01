From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: cleaned up iconv dependencies of inputs to synthpop
Date: Wed, 01 Feb 2023 11:15:20 +0000
Message-ID: <212539.r1278912401@nixpkgs.nixlore.dev>
In-Reply-To: <212539@nixpkgs.nixlore.dev>
References: <212539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212539#pullrequestreview-1278912401
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you fix the typo in the commit message? Otherwise, is this aarch64 specific? Synthpop seems to load for me without this patch on x86_64.
