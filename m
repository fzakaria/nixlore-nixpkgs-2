From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimpPlugins: replace references to registry.gimp.org
Date: Tue, 10 Nov 2020 22:33:10 +0000
Message-ID: <103348.c725007740@nixpkgs.nixlore.dev>
In-Reply-To: <103348@nixpkgs.nixlore.dev>
References: <103348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103348#issuecomment-725007740
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mh yeah that would work probably. I just went through every hash and invalidated it, so now we know that nothing changed besides `lqrPlugin`, which I had to bump.
