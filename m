From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nickel: 0.3.1 -> 1.0.0, nls: init at 1.0.0
Date: Thu, 18 May 2023 13:47:20 +0000
Message-ID: <232413.c1553083455@nixpkgs.nixlore.dev>
In-Reply-To: <232413@nixpkgs.nixlore.dev>
References: <232413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232413#issuecomment-1553083455
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed I missed inheriting `meta.license` in nls which I've now added.
