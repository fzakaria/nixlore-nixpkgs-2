From: "the-argus" <the-argus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Patch chromium to search for extensions from $CHROMIUM_EXTENSION_DIRECTORY instead of /usr/share/chromium/extensions
Date: Tue, 23 Aug 2022 19:48:03 +0000
Message-ID: <187899.c1224741609@nixpkgs.nixlore.dev>
In-Reply-To: <187899@nixpkgs.nixlore.dev>
References: <187899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187899#issuecomment-1224741609
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay great, everything works.  I spent a lot of time typing ``CHROMIUM_EXTENSIONS_DIRECTORY`` instead of the _correct_ ``CHROMIUM_EXTENSION_DIRECTORY`` but eventually realized everything was good. Plus it only took 6h50m22s to build!
