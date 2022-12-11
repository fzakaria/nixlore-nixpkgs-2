From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect: add xdg-utils build dependency
Date: Sun, 11 Dec 2022 02:09:04 +0000
Message-ID: <205543.c1345435635@nixpkgs.nixlore.dev>
In-Reply-To: <205543@nixpkgs.nixlore.dev>
References: <205543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205543#issuecomment-1345435635
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was able to build and test the changes locally and verify that they work. In my test, I ended up rebuilding with `networkmanager-openconnect` still listed as a plugin for NetworkManager.
