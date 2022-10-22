From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enhancement: enable dynamic triple/double buffering (v4) in gnome.mutter
Date: Sat, 22 Oct 2022 09:32:34 +0000
Message-ID: <197181.c1287694413@nixpkgs.nixlore.dev>
In-Reply-To: <197181@nixpkgs.nixlore.dev>
References: <197181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197181#issuecomment-1287694413
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the suggestion.

I believe Ubuntu ships the patch because they created it. We are aiming for as close to a vanilla GNOME experience as practical so I do not think it makes sense to apply random patches, especially when they are still being worked on. Moreover, we do not have resources to review such a huge patch set in depth and QA it, especially with release freeze in effect.
