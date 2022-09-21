From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [22.05] firefox-unwrapped: 104.0.2 -> 105.0; firefox-esr-102-unwrapped: 102.2.0esr -> 102.3.0esr
Date: Wed, 21 Sep 2022 11:47:07 +0000
Message-ID: <192093.c1253591954@nixpkgs.nixlore.dev>
In-Reply-To: <192093@nixpkgs.nixlore.dev>
References: <192093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192093#issuecomment-1253591954
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build times really are long nowadays. (since profiling, I presume)

Two builds & profiling in between. Before pgo it was ~21 minutes for me. WIth pgo it's ~52 minutes.
