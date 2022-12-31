From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Julia build system
Date: Sat, 31 Dec 2022 15:51:20 +0000
Message-ID: <208379.c1368244528@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379#issuecomment-1368244528
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is super awesome.  Is there a way to go from a `manifest.toml`to the packages list without resolving and locking all the dependencies manually? Is `builtins.fromToml` enough?  

If there is an accepted way of building this up from a `manifest.toml` that would be a good addition to the docs.
