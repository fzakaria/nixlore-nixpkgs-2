From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddclient: 3.9.1 -> 3.10.0
Date: Sat, 06 Aug 2022 12:51:21 +0000
Message-ID: <173384.r1064304831@nixpkgs.nixlore.dev>
In-Reply-To: <173384@nixpkgs.nixlore.dev>
References: <173384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173384#pullrequestreview-1064304831
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I think we should have an alias for IOSocketInet6 ->  IOSocketINET6, or a throw saying it's been renamed.

Also note that this bump is to a pre-release, and the latest upstream release is still 3.9.1.
