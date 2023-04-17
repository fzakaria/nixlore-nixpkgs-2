From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Mon, 17 Apr 2023 19:05:56 +0000
Message-ID: <197547.c1511935619@nixpkgs.nixlore.dev>
In-Reply-To: <197547@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#issuecomment-1511935619
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think it actually ended up weird?

Hmm yeah somewhat, because the covered concepts are not very relevant to most module system users. But in the docs team we also agreed to really just have reference docs in the NixOS/Nixpkgs/Nix manuals, so it actually fits into that model. Tutorials for new users should be in another place then.

So yes, I take that back, let's have these docs :)
