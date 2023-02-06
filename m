From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vieb: 9.5.0 -> 9.5.1
Date: Mon, 06 Feb 2023 09:56:16 +0000
Message-ID: <214876.c1418808858@nixpkgs.nixlore.dev>
In-Reply-To: <214876@nixpkgs.nixlore.dev>
References: <214876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214876#issuecomment-1418808858
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going back over it... why am I setting `-e -o pipefail` twice anyway? I should probably clean that up a bit.
