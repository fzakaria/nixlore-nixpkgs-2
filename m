From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.channels: 3.0.5 -> 4.0.0, python310Packages.daphne: 3.0.2 -> 4.0.0
Date: Fri, 21 Oct 2022 12:51:36 +0000
Message-ID: <197042.c1286921219@nixpkgs.nixlore.dev>
In-Reply-To: <197042@nixpkgs.nixlore.dev>
References: <197042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197042#issuecomment-1286921219
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. Figured out that there is an error in the new versions and this is why the tests fail (as they should). Could you have a look at https://github.com/gador/nixpkgs/tree/pr-197042 and incorporate it in this PR? 

Edit: Easier to look at https://github.com/NixOS/nixpkgs/commit/660cc66ce7cd586bde8e3734159e55e52f55bbd9
