From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: init 3.22, 3.23 and 3.24
Date: Thu, 10 Aug 2023 13:22:23 +0000
Message-ID: <235392.c1673216766@nixpkgs.nixlore.dev>
In-Reply-To: <235392@nixpkgs.nixlore.dev>
References: <235392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235392#issuecomment-1673216766
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh OK no worry.
I have a few questions:
- Should I just add `protobuf3_24` without changing the default protobuf version or should I also set `protobuf = protobuf3_24` ?
- Against which branch should I do my PR ? If I change the default `protobuf` version, I guess that I should be targeting `staging` as you did in your PR right ?
