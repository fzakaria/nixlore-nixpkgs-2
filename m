From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjpeg_turbo: 2.1.5.1 -> 3.0.0
Date: Sun, 13 Aug 2023 21:25:54 +0000
Message-ID: <248969.c1676466727@nixpkgs.nixlore.dev>
In-Reply-To: <248969@nixpkgs.nixlore.dev>
References: <248969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248969#issuecomment-1676466727
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly. However, it looks like the API changes are in the _turbojpeg_ API, and I suspect the vast vast majority of packages will be using the _libjpeg_ API.
