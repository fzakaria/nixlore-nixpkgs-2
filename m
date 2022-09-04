From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: stdenv.mkDerivation: topologically sorted phases
Date: Sun, 04 Sep 2022 20:37:44 +0000
Message-ID: <189714.c1236411253@nixpkgs.nixlore.dev>
In-Reply-To: <189714@nixpkgs.nixlore.dev>
References: <189714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189714#issuecomment-1236411253
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the intention to allow running the phases in parallel in a BFS manner?
