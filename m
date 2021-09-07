From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_12: fix cross-compilation
Date: Tue, 07 Sep 2021 16:40:08 +0000
Message-ID: <136923.c914459166@nixpkgs.nixlore.dev>
In-Reply-To: <136923@nixpkgs.nixlore.dev>
References: <136923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136923#issuecomment-914459166
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fine, an older version of mesa builds with this.

Still need to change it to support pkgsStatic and gnu32.
