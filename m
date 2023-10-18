From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fit-trackee: init at 0.7.15
Date: Wed, 18 Oct 2023 14:34:43 +0000
Message-ID: <227869.c1768602645@nixpkgs.nixlore.dev>
In-Reply-To: <227869@nixpkgs.nixlore.dev>
References: <227869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227869#issuecomment-1768602645
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 227869` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build:

- fit-trackee
- fit-trackee.dist
- python310Packages.dramatiq
- python310Packages.dramatiq.dist
- python310Packages.flask-dramatiq
- python310Packages.flask-dramatiq.dist
- python310Packages.periodiq
- python310Packages.periodiq.dist
- python311Packages.dramatiq
- python311Packages.dramatiq.dist
- python311Packages.flask-dramatiq
- python311Packages.flask-dramatiq.dist
- python311Packages.periodiq
- python311Packages.periodiq.dist

  8 packages built:

- python310Packages.staticmap
- python310Packages.staticmap.dist
- python310Packages.watchdog-gevent
- python310Packages.watchdog-gevent.dist
- python311Packages.staticmap
- python311Packages.staticmap.dist
- python311Packages.watchdog-gevent
- python311Packages.watchdog-gevent.dist
