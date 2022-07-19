From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jabref SIGSEGV
Date: Tue, 19 Jul 2022 08:54:24 +0000
Message-ID: <182065.c1188783209@nixpkgs.nixlore.dev>
In-Reply-To: <182065@nixpkgs.nixlore.dev>
References: <182065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182065#issuecomment-1188783209
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you installed it from 22.05? It does crash so I fixed it in https://github.com/NixOS/nixpkgs/pull/162593. This fixed version is only available in unstable channel.
