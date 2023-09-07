From: "jslight90" <jslight90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert "[23.05] gitlab: 16.1.4 -> 16.3.1"
Date: Thu, 07 Sep 2023 04:37:50 +0000
Message-ID: <253631.c1709463557@nixpkgs.nixlore.dev>
In-Reply-To: <253631@nixpkgs.nixlore.dev>
References: <253631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253631#issuecomment-1709463557
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to temporarily resolve this with a nixpkgs overlay that sets Git to version 2.41.0.
