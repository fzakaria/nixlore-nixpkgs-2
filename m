From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-gui: 0.18.1.0 -> 0.18.1.1
Date: Thu, 22 Sep 2022 10:48:57 +0000
Message-ID: <192329.c1254854072@nixpkgs.nixlore.dev>
In-Reply-To: <192329@nixpkgs.nixlore.dev>
References: <192329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192329#issuecomment-1254854072
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny, please don't merge monero updates without proper testing, the build succeeding is not enough.
I always test by setting up a node with the new version, connecting a client to it and check if it can sync.
