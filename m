From: "kristoff3r" <kristoff3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: enable login and fix journal logging
Date: Mon, 05 Jul 2021 08:18:04 +0000
Message-ID: <115615.c873907621@nixpkgs.nixlore.dev>
In-Reply-To: <115615@nixpkgs.nixlore.dev>
References: <115615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115615#issuecomment-873907621
X-GitHub-Login: kristoff3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason to set `journal` explicitly or could we merge #102769 instead?

It defaults to `journal`, so that PR can be merged instead.
