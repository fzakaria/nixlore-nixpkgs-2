From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox changed the way the timeZone is returned
Date: Fri, 04 Aug 2023 14:18:14 +0000
Message-ID: <247105.c1665686825@nixpkgs.nixlore.dev>
In-Reply-To: <247105@nixpkgs.nixlore.dev>
References: <247105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247105#issuecomment-1665686825
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @bobby285271 

I first thought it's different, as I do get a timezone (and not UTC). But setting the TZ environment variable fixed my problem as well, so I guess it's a duplicate. Thanks for pointing out.
