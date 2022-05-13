From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-parser: fix i686 build
Date: Fri, 13 May 2022 14:26:42 +0000
Message-ID: <172866.r972346981@nixpkgs.nixlore.dev>
In-Reply-To: <172866@nixpkgs.nixlore.dev>
References: <172866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172866#pullrequestreview-972346981
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

but this means that the patch will rot over time because i686/aarch32 is usually not tested when updating packages.
