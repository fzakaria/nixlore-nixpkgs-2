From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourse NixOS test keeps restarting discourse
Date: Thu, 23 Sep 2021 07:10:39 +0000
Message-ID: <138844.c925557211@nixpkgs.nixlore.dev>
In-Reply-To: <138844@nixpkgs.nixlore.dev>
References: <138844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138844#issuecomment-925557211
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> updates themes and regenerates missing optimized images

I think it was that: I remember seeing lots of imagemagick processes running in parallel.
I had considered Discourse for a quick demo in a talk on NixOS, because it was taking >20min to start the service, in the end I opted for Jitsi Meet.
