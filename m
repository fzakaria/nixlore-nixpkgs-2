From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-dock: init at 0.3.2
Date: Wed, 16 Nov 2022 00:10:51 +0000
Message-ID: <201362.r1181710212@nixpkgs.nixlore.dev>
In-Reply-To: <201362@nixpkgs.nixlore.dev>
References: <201362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201362#pullrequestreview-1181710212
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Missing `ldflags = [ "-s" "-w" ];`, related to #177698.
