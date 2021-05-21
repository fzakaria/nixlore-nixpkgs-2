From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman: Add docker socket support
Date: Fri, 21 May 2021 13:18:03 +0000
Message-ID: <123841.c845944083@nixpkgs.nixlore.dev>
In-Reply-To: <123841@nixpkgs.nixlore.dev>
References: <123841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123841#issuecomment-845944083
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there some way the `networkSocket` option can allow for a different proxy, defaulting to `ghostunnel`, so we can have the best of both worlds (sane defaults and optionality with respect to the choice of proxy)?
