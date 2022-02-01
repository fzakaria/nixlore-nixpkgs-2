From: "danilevy1212" <danilevy1212@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: 0.6.6 -> 0.6.17
Date: Tue, 01 Feb 2022 16:51:55 +0000
Message-ID: <157251.c1027056511@nixpkgs.nixlore.dev>
In-Reply-To: <157251@nixpkgs.nixlore.dev>
References: <157251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157251#issuecomment-1027056511
X-GitHub-Login: danilevy1212
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jakobneufeld About the AUR package. I don't think there is any tool like that. What I meant is going through the package definition, pinning the dependencies in arch and changing them to the analog ones in nixpkgs and translating it's install scripts to nixpkgs.
It's a bunch of work, should be last resort if the flatpak doesn't work either :/
