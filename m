From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Mon, 17 Apr 2023 18:31:50 +0000
Message-ID: <197547.c1511882411@nixpkgs.nixlore.dev>
In-Reply-To: <197547@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#issuecomment-1511882411
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's documented to the current standard for module system documentation, which is barely above zero: code comments only.
> I'll make an attempt to improve this, but I'm concerned that it will further delay this PR.

Yeah that's true. In this case I think we shouldn't bother with documentation in this PR. It's weird to have documentation on the module system but only just enough to a explain a very specific advanced feature that is only just introduced.
