From: "panda2134" <panda2134@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] netlify-cli: 6.13.2 -> 12.2.4, esbuild_netlify: 0.13.6 -> 0.14.39
Date: Wed, 23 Nov 2022 19:25:56 +0000
Message-ID: <201937.c1325560758@nixpkgs.nixlore.dev>
In-Reply-To: <201937@nixpkgs.nixlore.dev>
References: <201937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201937#issuecomment-1325560758
X-GitHub-Login: panda2134
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @panda2134 that explains a lot. I was using an ssh session, so I didn't see it. Which port did you allow? Is this necessary for listening on localhost, or only when listening on network-accessible addresses?

Alternatively you can try turning off the firewall entirely (in System Preferences) and see if the tests pass.
