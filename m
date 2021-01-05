From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Inline more of the static overlay
Date: Tue, 05 Jan 2021 03:29:51 +0000
Message-ID: <108350.c754367387@nixpkgs.nixlore.dev>
In-Reply-To: <108350@nixpkgs.nixlore.dev>
References: <108350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108350#issuecomment-754367387
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh the hash changes are because some `preConfigure` became unconditional. Eh, the medicine is worse than the disease for that one.
