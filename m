From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thermald: disable network access
Date: Sat, 15 Jan 2022 22:01:15 +0000
Message-ID: <155142.c1013760845@nixpkgs.nixlore.dev>
In-Reply-To: <155142@nixpkgs.nixlore.dev>
References: <155142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155142#issuecomment-1013760845
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course, it would be a lot better to have this upstreamed, but given the amount of services that could be hardened, this will be very complicated to have all upstream to agree with changes in a reasonable time.

I think we need to discuss this topic a bit on the discourse because this is important to know what we want and then how to implement it (case by case, opt-in, opt-out, upstream only).
