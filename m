From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyrsa: use OpenSSL 1.1.x instead of 3.x
Date: Wed, 15 Mar 2023 17:25:48 +0000
Message-ID: <221333.c1470452933@nixpkgs.nixlore.dev>
In-Reply-To: <221333@nixpkgs.nixlore.dev>
References: <221333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221333#issuecomment-1470452933
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry, I didn't look closely enough. Since you mentioned 3.0.8 and 3.0.9, I somehow assumed that's what we had on release and master.

Either solution, updating to 3.0.9 or pinning it to `openssl_1_1` on release seems fine to me.
