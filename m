From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsv: 0.9-1 -> 3.0
Date: Thu, 29 Sep 2022 10:38:48 +0000
Message-ID: <193491.c1262095866@nixpkgs.nixlore.dev>
In-Reply-To: <193491@nixpkgs.nixlore.dev>
References: <193491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193491#issuecomment-1262095866
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be somewhat broken: the context menus in the sidebar are empty (at least they're also in the main view, so it's probably ok). Also it crashes right away if you switch to tree view in a relatively large directory (not that the previous fsv would be usable in this situation).
