From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: use disallowedReferences instead of custom postFixup
Date: Fri, 11 Aug 2023 08:19:30 +0000
Message-ID: <247268.c1674374027@nixpkgs.nixlore.dev>
In-Reply-To: <247268@nixpkgs.nixlore.dev>
References: <247268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247268#issuecomment-1674374027
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why it was there, but perhaps the conditioning is worth keeping?  (via `optional(s)`)
