From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxc-container: remove deprecated literalExample
Date: Wed, 10 Nov 2021 18:55:29 +0000
Message-ID: <145394.c965643607@nixpkgs.nixlore.dev>
In-Reply-To: <145394@nixpkgs.nixlore.dev>
References: <145394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145394#issuecomment-965643607
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, but the commit title is really long.  Try and keep them short, like "treewide: remove remaining stdenv.lib and literalExample uses", and then explain the rest (like that these functions are deprecated) in the body.
