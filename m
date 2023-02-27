From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11: default to the modesetting driver
Date: Mon, 27 Feb 2023 20:21:19 +0000
Message-ID: <218437.c1447028202@nixpkgs.nixlore.dev>
In-Reply-To: <218437@nixpkgs.nixlore.dev>
References: <218437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218437#issuecomment-1447028202
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had similar experience with tearing on intel. My only option was using a compositor which I don't want so I switches back to `intel` and used `TearFree`.
