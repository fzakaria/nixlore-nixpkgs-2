From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] traefik: 2.2.8 -> 2.4.6
Date: Mon, 22 Mar 2021 18:41:42 +0000
Message-ID: <116942.c804302922@nixpkgs.nixlore.dev>
In-Reply-To: <116942@nixpkgs.nixlore.dev>
References: <116942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116942#issuecomment-804302922
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If possible, it's nice to be able to stick to the same version in the stable branch as it means there's much less chance of introducing behaviour change, which is what users of the stable release are often trying to avoid. As for maintainability, it's much less of a concern because the stable branch doesn't have a long-term future. It will be out of support by autumn.
