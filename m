From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services/backup/syncoid: add per-command user option
Date: Mon, 18 Sep 2023 22:52:40 +0000
Message-ID: <208121.c1724570209@nixpkgs.nixlore.dev>
In-Reply-To: <208121@nixpkgs.nixlore.dev>
References: <208121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208121#issuecomment-1724570209
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think using `DynamicUser` as implemented in #236729 might be a better solution.
