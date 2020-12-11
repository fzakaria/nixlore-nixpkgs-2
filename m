From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wxPython_4_0: build on darwin
Date: Fri, 11 Dec 2020 08:48:37 +0000
Message-ID: <105159.c743060587@nixpkgs.nixlore.dev>
In-Reply-To: <105159@nixpkgs.nixlore.dev>
References: <105159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105159#issuecomment-743060587
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I'm confused, because something you did with force-pushing made [this change, which should fix the `wxmac` build](https://github.com/NixOS/nixpkgs/commit/0ee3ef03cf73e91aef887bd1b64da9b62cf24fb0) disappear. I suggest not force-pushing at all, if we work on small changes like this one and the repository allows for squash merging.
