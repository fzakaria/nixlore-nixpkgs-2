From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixops: unbreak
Date: Wed, 10 Mar 2021 18:42:36 +0000
Message-ID: <115779.c795892271@nixpkgs.nixlore.dev>
In-Reply-To: <115779@nixpkgs.nixlore.dev>
References: <115779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115779#issuecomment-795892271
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reduce the amount of rebuilds on master it would probably help not to include the `dropped support for Python 2.7` commits there for now, and push those to staging instead.
