From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: 1.47.0 -> 1.49.0
Date: Mon, 13 Jun 2022 17:56:37 +0000
Message-ID: <177450.c1154214770@nixpkgs.nixlore.dev>
In-Reply-To: <177450@nixpkgs.nixlore.dev>
References: <177450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177450#issuecomment-1154214770
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry! The `10.rebuild-linux: 1` label made me think that there's no need to have this go to staging-next, but it needs the pyjwt bump from that branch to build successfully.
