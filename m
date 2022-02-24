From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] hadoop: add aarch64 support
Date: Thu, 24 Feb 2022 16:27:28 +0000
Message-ID: <158613.c1050033310@nixpkgs.nixlore.dev>
In-Reply-To: <158613@nixpkgs.nixlore.dev>
References: <158613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158613#issuecomment-1050033310
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually looked into building Hadoop from source, but all the Java tooling threw me... maybe I'll try again?

As long as the builds are cached, end-users shouldn't have to compile it themselves, right? And we can always offer the binary distribution alongside it.
