From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gitea: reconcile module requirements for forgejo
Date: Mon, 24 Jul 2023 22:12:06 +0000
Message-ID: <244866.c1648695272@nixpkgs.nixlore.dev>
In-Reply-To: <244866@nixpkgs.nixlore.dev>
References: <244866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244866#issuecomment-1648695272
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, now that everybody got to speak their piece and the decision seems to be settled, I feel less bad about potentially hijacking the thread, while we wait for the new forgejo module:

@techknowlogick: first of all thank you very much, for holding your hand out on part of gitea!

> ... contributed some bug fixes, they have let the Gitea team that there are many parts that they won't be contributing upstream ...

From the outset forgejo looks to me like 2.5 pages of moderately well-kept cherry-tip / rebase-outbox commits. A lot of it dealing with CI and branding. So for me, it's also a how-to for which places to look at in gitea for customization.

Are there any parts from forgejo, that you'd look at having in gitea?
