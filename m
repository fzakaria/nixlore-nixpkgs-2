From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/navidrome: init module and test
Date: Wed, 03 Mar 2021 18:07:35 +0000
Message-ID: <106008.c789944221@nixpkgs.nixlore.dev>
In-Reply-To: <106008@nixpkgs.nixlore.dev>
References: <106008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106008#issuecomment-789944221
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason that the `user`/`group` under which the service is running cannot be configured? Is it assumed that any needed permission adjustement should be made by adding `navidrome` to groups as needed?
