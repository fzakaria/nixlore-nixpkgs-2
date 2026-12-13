From: "David-Moody" <David-Moody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextflow: 26.10.7 -> 26.10.8
Date: Sun, 13 Dec 2026 23:17:18 +0000
Message-ID: <601976.c7682419493@nixpkgs.nixlore.dev>
In-Reply-To: <601976@nixpkgs.nixlore.dev>
References: <601976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601976#issuecomment-7682419493
X-GitHub-Login: David-Moody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213231718.eb50SpgwZZYwQm9z-PG9rbDCny6VakX7tufQeGP_y5Y@z>

I don't currently have access to a MacOS machine for building / testing purposes so I can't support that case. @mulatta I think you might be the only one with MacOS. I can see you last had good darwin nixpkgs-review for upgrading to 26.10.0 https://github.com/NixOS/nixpkgs/pull/574461. Could you please try building at some point? It might've broke due to me re-adding strict deps in https://github.com/NixOS/nixpkgs/pull/599678.
