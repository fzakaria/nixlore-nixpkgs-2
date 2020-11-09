From: "ilmari-lauhakangas" <ilmari-lauhakangas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: Use --without-system-libnumbertext instead of --disable-libnumbertext
Date: Mon, 09 Nov 2020 11:53:08 +0000
Message-ID: <103185.c723966408@nixpkgs.nixlore.dev>
In-Reply-To: <103185@nixpkgs.nixlore.dev>
References: <103185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103185#issuecomment-723966408
X-GitHub-Login: ilmari-lauhakangas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any change for it, though?
> 
> It is generated indiscriminately from the hopefully-full list of downloads the build system knows about.

libnumbertext was disabled, so now it would be downloaded as external. I was wondering, if I need to add it immediately, but maybe you will add it upon the next version increment.
