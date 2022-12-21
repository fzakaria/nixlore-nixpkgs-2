From: "ifropc" <ifropc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-jdk: add JCEF support
Date: Wed, 21 Dec 2022 23:31:06 +0000
Message-ID: <196738.c1362218351@nixpkgs.nixlore.dev>
In-Reply-To: <196738@nixpkgs.nixlore.dev>
References: <196738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196738#issuecomment-1362218351
X-GitHub-Login: ifropc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will probably work, but version in master is 222, so if PR is merged as is, it will break things for somebody else too (potentially) 
I would say it's a good idea to either rollback SDK or upgrade IDEA in this PR to 223
