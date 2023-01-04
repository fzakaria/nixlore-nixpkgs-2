From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless-ngx: fix module 1.10.2
Date: Wed, 04 Jan 2023 19:49:06 +0000
Message-ID: <207754.c1371349600@nixpkgs.nixlore.dev>
In-Reply-To: <207754@nixpkgs.nixlore.dev>
References: <207754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207754#issuecomment-1371349600
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leona-ya that seems surprising, I had an issue due to the missing dependency when `nixos-rebuild switch`ing after updating my nixpkgs input.

Will have to see if it happens again in the future.
