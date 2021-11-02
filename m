From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases: add linux_5_15 aliases
Date: Tue, 02 Nov 2021 06:22:21 +0000
Message-ID: <144166.c957133428@nixpkgs.nixlore.dev>
In-Reply-To: <144166@nixpkgs.nixlore.dev>
References: <144166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144166#issuecomment-957133428
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Ma27, would it help the migration to add a throw to aliases pointing out to the change?
> 
> `linuxPackages_5_15 = throw "Deprecated; [Reference]"`

Yes, the idea was to do that eventually. Probably not before 21:11 lands though.
