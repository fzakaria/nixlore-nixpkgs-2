From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] expat: 2.4.6 -> 2.4.7
Date: Sat, 05 Mar 2022 17:16:40 +0000
Message-ID: <162889.c1059799513@nixpkgs.nixlore.dev>
In-Reply-To: <162889@nixpkgs.nixlore.dev>
References: <162889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162889#issuecomment-1059799513
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `python3Packages.xmltodict` is easily broken by expat, it's worth adding it to `expat`'s `passthru.tests`.
