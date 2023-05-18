From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang_26: init at 26.0
Date: Thu, 18 May 2023 12:14:11 +0000
Message-ID: <232278.c1552966463@nixpkgs.nixlore.dev>
In-Reply-To: <232278@nixpkgs.nixlore.dev>
References: <232278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232278#issuecomment-1552966463
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

correct next to line 103, if you don't add the erlang_26 there, it doesn't get picked up as a new package.
By default beam interpreters aren't build IIRC.
