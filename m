From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentofu: init at v1.6.0-alpha1
Date: Wed, 04 Oct 2023 19:29:00 +0000
Message-ID: <256307.c1747509102@nixpkgs.nixlore.dev>
In-Reply-To: <256307@nixpkgs.nixlore.dev>
References: <256307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256307#issuecomment-1747509102
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @azahi yeah not sure what's up with that or how we want to proceed, whether it be removing the tests or ignoring them for the time being.

The PR looks good and I also want to see this merged. I guess we can just disable checks for now and leave a comment explaining the reasoning. The most important part is to not to forget about all of that later :)

> Could be related to that

I think they broke something on their end. It just returns "Missing Authentication Token".
