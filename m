From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellcheck: deprecate phases
Date: Mon, 19 Jul 2021 15:34:54 +0000
Message-ID: <130541.c882647224@nixpkgs.nixlore.dev>
In-Reply-To: <130541@nixpkgs.nixlore.dev>
References: <130541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130541#issuecomment-882647224
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> please check if it is working. not sure why it was defined at all

I’d suggest to do the checking work before opening a PR, removing a line of code is kinda trivial compared to checking whether it doesn’t break the build.
