From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] powerdns-admin: init at 0.2.3
Date: Sun, 07 Mar 2021 21:25:04 +0000
Message-ID: <109841.c792356016@nixpkgs.nixlore.dev>
In-Reply-To: <109841@nixpkgs.nixlore.dev>
References: <109841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109841#issuecomment-792356016
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Ok, looks like the upstream has [removed the dependency](https://github.com/onelogin/python3-saml/pull/236) and the commit doesn't introduce any API/functionality changes, so I've added the patch. Also took the liberty to bump it to 1.10.1.
