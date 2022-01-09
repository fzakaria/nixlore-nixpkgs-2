From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Slim down iso_gnome output size
Date: Sun, 09 Jan 2022 01:41:39 +0000
Message-ID: <154064.c1008209237@nixpkgs.nixlore.dev>
In-Reply-To: <154064@nixpkgs.nixlore.dev>
References: <154064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154064#issuecomment-1008209237
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This time I seem to have only scraped off few megabytes. Even adding `dev` output to `python3.pkgs.brotliffi` only seems to have saved less than 200 bytes and that is almost a mass rebuild.
