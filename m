From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mafft: init at 7.487
Date: Sat, 16 Jul 2022 00:22:29 +0000
Message-ID: <138255.c1186036219@nixpkgs.nixlore.dev>
In-Reply-To: <138255@nixpkgs.nixlore.dev>
References: <138255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138255#issuecomment-1186036219
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke eval, we removed `longkeyid` a few weeks ago. Fixed in https://github.com/NixOS/nixpkgs/pull/181661.
