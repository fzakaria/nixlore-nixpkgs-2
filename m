From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress: 6.0.3 -> 6.1.1
Date: Mon, 02 Jan 2023 09:54:00 +0000
Message-ID: <208529.c1368789104@nixpkgs.nixlore.dev>
In-Reply-To: <208529@nixpkgs.nixlore.dev>
References: <208529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208529#issuecomment-1368789104
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the backport label - is this a security fix?
> 
> Is the 6.0 branch being abandoned?

The 6.0 branch is still supported and currently at 6.0.3. I'm not sure if 6.1 introduced any security fixes but you're right, we shouldn't backport it and stay with 6.0 on NixOS 22.11
