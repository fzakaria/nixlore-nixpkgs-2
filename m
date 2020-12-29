From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appdaemon: relax dependencies
Date: Tue, 29 Dec 2020 09:17:20 +0000
Message-ID: <106811.c752007065@nixpkgs.nixlore.dev>
In-Reply-To: <106811@nixpkgs.nixlore.dev>
References: <106811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106811#issuecomment-752007065
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@freezeboy Would you mind using `patches` instead? That's a better idea if there's a lot to patch cause then patching fails if something changes upstream.
