From: "budimanjojo" <budimanjojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zellij stopped working
Date: Sat, 11 Mar 2023 04:04:27 +0000
Message-ID: <216961.c1464818252@nixpkgs.nixlore.dev>
In-Reply-To: <216961@nixpkgs.nixlore.dev>
References: <216961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216961#issuecomment-1464818252
X-GitHub-Login: budimanjojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is an upstream issue rather than NixOS issue because the workaround above fixed my problem too, and it's also mentioned in `zellij` `v0.35.1` release note https://github.com/zellij-org/zellij/releases/tag/v0.35.1. There's also `v0.35.2` released 14 hours ago. So yes this should be closed and people should report to upstream instead because this is not the `rust` build problem like I assume it was (my mistake).
