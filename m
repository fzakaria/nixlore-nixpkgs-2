From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Upgrade from PHP 8.1 to 8.2 as default PHP
Date: Fri, 23 Jun 2023 20:31:52 +0000
Message-ID: <239449.c1604915981@nixpkgs.nixlore.dev>
In-Reply-To: <239449@nixpkgs.nixlore.dev>
References: <239449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239449#issuecomment-1604915981
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not upgrade? It's not like we're dropping 8.1 and people can still use it if they like. Other distros (even debian, https://www.debian.org/News/2023/20230610) is shipping PHP 8.2 by default.

Regarding the question "What is the best moment to switch the default PHP version?" I don't have a strong opinion on this either and I don't know what would be the best approach with this. I guess we definitely should do that before the end of the active support. So technically, this PR is fine!
