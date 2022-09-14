From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf3_21: 3.21.2 -> 21.5, update versioning scheme
Date: Wed, 14 Sep 2022 21:24:18 +0000
Message-ID: <191207.c1247317631@nixpkgs.nixlore.dev>
In-Reply-To: <191207@nixpkgs.nixlore.dev>
References: <191207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191207#issuecomment-1247317631
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO we should also try to reduce the number of protobuf variants we have.

I think the maintenance is pretty minimal. And protobuf is pretty pedantic about which versions you use, so I think we should keep around the non-EOL versions.
