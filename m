From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: remove suggestion about the order of arguments
Date: Thu, 17 Aug 2023 20:28:14 +0000
Message-ID: <247424.c1682929539@nixpkgs.nixlore.dev>
In-Reply-To: <247424@nixpkgs.nixlore.dev>
References: <247424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247424#issuecomment-1682929539
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But there is another coding convention being enforced already by this document - namely, "_`lib` first; order of appearance otherwise_".

Therefore, any external tool like nixpkgs-hammering is bound to this convention.

So, this paragraph should be removed, I believe.
