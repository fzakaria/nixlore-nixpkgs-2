From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify, can't override nss
Date: Mon, 01 May 2023 12:25:01 +0000
Message-ID: <227449.c1529660726@nixpkgs.nixlore.dev>
In-Reply-To: <227449@nixpkgs.nixlore.dev>
References: <227449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227449#issuecomment-1529660726
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Facing the same issue, as I had an override with `deviceScaleFactor`. Looks like this was broken in #195473 (cc @Enzime ).
