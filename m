From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mysql: harden default configuration
Date: Sat, 19 Feb 2022 13:35:32 +0000
Message-ID: <160310.c1046020203@nixpkgs.nixlore.dev>
In-Reply-To: <160310@nixpkgs.nixlore.dev>
References: <160310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160310#issuecomment-1046020203
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CentOS at least doesn't have anonymous users nor `test` database out of the box. Someone mentioned it to me before, so I checked and on CentOS 9 this appears to be true.

I feel like Debian and Ubuntu don't remove any of that, counting on the sysadmin to take care of it... but i can't recall. How does CentOS remove these users and databases?
