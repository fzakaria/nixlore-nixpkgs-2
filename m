From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dockerTools: normalize arch to GOARCH
Date: Thu, 24 Dec 2020 15:43:30 +0000
Message-ID: <106703.c750914185@nixpkgs.nixlore.dev>
In-Reply-To: <106703@nixpkgs.nixlore.dev>
References: <106703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106703#issuecomment-750914185
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If GOARCH is taking on a significance beyond `Go`, we might move to the lib to match the GCC arch and darwin arch, CC @matthewbauer
