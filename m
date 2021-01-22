From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiocoap: init at 0.4b3
Date: Fri, 22 Jan 2021 07:51:28 +0000
Message-ID: <109482.r574015325@nixpkgs.nixlore.dev>
In-Reply-To: <109482@nixpkgs.nixlore.dev>
References: <109482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109482#pullrequestreview-574015325
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aiocap seems like a well maintained library, but I just don't really like having "obsolete" libraries being trickled in with decent ones.

New python interpreters will generally introduce breaking changes and have unmaintained libraries makes the process a lot more difficult
