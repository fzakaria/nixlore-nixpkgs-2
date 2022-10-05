From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add note/warning about wipefs if older filesystem signatures were left during installation
Date: Wed, 05 Oct 2022 21:25:54 +0000
Message-ID: <193929.c1268994669@nixpkgs.nixlore.dev>
In-Reply-To: <193929@nixpkgs.nixlore.dev>
References: <193929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193929#issuecomment-1268994669
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fricklerhandwerk You are correct, where this change should be put isn't well-defined for now, and it isn't quite clear yet too.
Which NixOS maintainers should we tag here ? Maybe ZFS's NixOS package maintainer? Also, maybe this should be in OpenZFS documentation ? Or, as you've said in, perhaps a knowledge base on common pitfalls of formatting partitions ?
