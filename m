From: "gbytedev" <gbytedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ddev: init at 1.21.4
Date: Thu, 10 Aug 2023 17:29:11 +0000
Message-ID: <210579.c1673623927@nixpkgs.nixlore.dev>
In-Reply-To: <210579@nixpkgs.nixlore.dev>
References: <210579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210579#issuecomment-1673623927
X-GitHub-Login: gbytedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice! Is there a way to get notifications for that? How does it get updated (since we're at v1.22.1?)

Use the configuration from the [blog post](https://gbyte.dev/blog/use-ddev-nix-and-nixos) and the package will update along with the system. In terms of it being up to date in the NUR, it seems I am responsible for now. I subscribe to ddev and will be pushing relatively timely updates.

I believe you can subscribe to [my repository](https://github.com/gbytedev/nur-packages) directly to get updates on the package - this is where the NUR runner is pulling changes from.
