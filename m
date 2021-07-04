From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tvnamer: move out of python3Packages and fix requests-cache dependency
Date: Sun, 04 Jul 2021 13:47:21 +0000
Message-ID: <128848.c873594435@nixpkgs.nixlore.dev>
In-Reply-To: <128848@nixpkgs.nixlore.dev>
References: <128848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128848#issuecomment-873594435
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In principle, the removal of a python module warrants the addition of an alias but I doubt this was ever used as such so it seems rather pointless. Or am I missing something?
