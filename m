From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss-plugin-af-readability: init at unstable-2025-10-16
Date: Fri, 03 May 2024 17:35:59 +0000
Message-ID: <257927.c2093475315@nixpkgs.nixlore.dev>
In-Reply-To: <257927@nixpkgs.nixlore.dev>
References: <257927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257927#issuecomment-2093475315
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I can co-maintain. Managed to fix my issue with the plugin not showing up: it needs to be installed in a subfolder specifically called `af_readability`, see https://tt-rss.org/wiki/Plugins
