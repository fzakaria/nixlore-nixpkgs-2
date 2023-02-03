From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: translate manpages to mdoc
Date: Fri, 03 Feb 2023 01:23:01 +0000
Message-ID: <213256.c1414585202@nixpkgs.nixlore.dev>
In-Reply-To: <213256@nixpkgs.nixlore.dev>
References: <213256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213256#issuecomment-1414585202
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, since the remaining comments all seem very minor and external to the actual conversion, and having docbook manpages is blocking another thing we want to get done soon (rendering configuration.nix.5 from md directly if `! allowDocBook`) we'll go ahead and merge. the rendered output of the nixos manpages is equivalent or improved, which probably matters most, so any remaining issues can be fixed in follow-ups.
