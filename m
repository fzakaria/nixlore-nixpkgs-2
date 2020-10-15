From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.20.1 -> 1.21.0
Date: Thu, 15 Oct 2020 15:17:30 +0000
Message-ID: <100346.c709396658@nixpkgs.nixlore.dev>
In-Reply-To: <100346@nixpkgs.nixlore.dev>
References: <100346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100346#issuecomment-709396658
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> otherwise no security fixes included that "force" us to do it

So much for that: https://github.com/matrix-org/synapse/releases/tag/v1.21.2
"This fix was originally included in v1.21.0 but was missing a security advisory"

Good that you backported it anyways @Ma27
