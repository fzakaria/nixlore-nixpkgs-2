From: "oliverpauffley" <oliverpauffley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.protoc-gen-ts: init at 2.9.1
Date: Fri, 15 Dec 2023 10:13:04 +0000
Message-ID: <256170.c1857612224@nixpkgs.nixlore.dev>
In-Reply-To: <256170@nixpkgs.nixlore.dev>
References: <256170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256170#issuecomment-1857612224
X-GitHub-Login: oliverpauffley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @oliverpauffley from the quick glance at https://github.com/timostamm/protobuf-ts I don't see anything that immediately jumps at me as problematic though, so I think you you should be able to properly build it with Nix? Was there any reason you used the npm registry and not the GitHub repo as `src`?

@aqrln Nah I think I bounced between different examples and got stuck in different ways. I will try using the github source and push how I get on
