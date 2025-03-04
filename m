From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris wines can't open browser links with KIO Client
Date: Tue, 04 Mar 2025 04:27:00 +0000
Message-ID: <235995.c2696158610@nixpkgs.nixlore.dev>
In-Reply-To: <235995@nixpkgs.nixlore.dev>
References: <235995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235995#issuecomment-2696158610
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is the same issue as #160923. Try setting [xdg.portal.xdgOpenUsePortal](https://search.nixos.org/options?channel=24.11&show=xdg.portal.xdgOpenUsePortal&from=0&size=50&sort=relevance&type=packages&query=portal.).
