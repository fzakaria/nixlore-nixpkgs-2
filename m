From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdal: 2.4.0 -> 2.4.3
Date: Mon, 19 Dec 2022 23:59:34 +0000
Message-ID: <205757.c1358646505@nixpkgs.nixlore.dev>
In-Reply-To: <205757@nixpkgs.nixlore.dev>
References: <205757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205757#issuecomment-1358646505
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An example of a nasty surprise in a "bugfix" release is the big memory leak issue introduced in 2.4.1 (and then fixed in 2.4.3).
