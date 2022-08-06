From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grpc: 1.47.0 -> 1.48.0
Date: Sat, 06 Aug 2022 06:51:16 +0000
Message-ID: <182157.c1207161857@nixpkgs.nixlore.dev>
In-Reply-To: <182157@nixpkgs.nixlore.dev>
References: <182157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182157#issuecomment-1207161857
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happens when a new version of gRPC breaks Arrow again, if https://github.com/NixOS/nixpkgs/pull/185329 is merged? What's the process to follow? gRPC would not be able to be updated until Arrow is updated? What if the Arrow update still doesn't work with that gRPC version?
