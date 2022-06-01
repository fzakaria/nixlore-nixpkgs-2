From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: remove ``? null``
Date: Wed, 01 Jun 2022 14:08:22 +0000
Message-ID: <172200.c1143660652@nixpkgs.nixlore.dev>
In-Reply-To: <172200@nixpkgs.nixlore.dev>
References: <172200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172200#issuecomment-1143660652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you don't have ``? null`` in the inputs nix will complain if the packages are null.
