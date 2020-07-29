From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NSS issue prevent apps to connect anymore
Date: Wed, 29 Jul 2020 04:05:11 +0000
Message-ID: <93955.c665418028@nixpkgs.nixlore.dev>
In-Reply-To: <93955@nixpkgs.nixlore.dev>
References: <93955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93955#issuecomment-665418028
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This also affects Bitwarden and potentially Steam. Temporarily using nss_3_44 for the nss package in Bitwarden & Discord works.

Slack also seems to work with `nss_3_44`, but not `nss_3_54`
