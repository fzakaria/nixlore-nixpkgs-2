From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/httpd: remove unnecessary sendmail configuration
Date: Thu, 01 Oct 2020 14:32:29 +0000
Message-ID: <99251.c702177178@nixpkgs.nixlore.dev>
In-Reply-To: <99251@nixpkgs.nixlore.dev>
References: <99251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99251#issuecomment-702177178
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like https://github.com/NixOS/nixpkgs/blob/730751e73136c372b8e64617a6e49dc9752640a0/nixos/modules/services/web-servers/phpfpm/default.nix#L30 can be cleaned up a bit too. @xfix - are you interested in tackling that?
