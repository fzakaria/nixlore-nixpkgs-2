From: "Algram" <Algram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openrazer daemon stopped working
Date: Tue, 14 Jul 2020 06:59:52 +0000
Message-ID: <92959.c658007188@nixpkgs.nixlore.dev>
In-Reply-To: <92959@nixpkgs.nixlore.dev>
References: <92959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92959#issuecomment-658007188
X-GitHub-Login: Algram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@evanjs I changed my setup so that sway gets started via GDM. Now it works! It seems like something the displayManager adds is needed for openrazer.

One follow up question: Is there an easy way to quickly test openrazer 2.8.0? I have a Razer Viper Ultimate and support for this mouse is only in the latest release.

Thanks a lot!
