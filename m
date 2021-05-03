From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: 2020-06-19 -> 2020-10-08
Date: Mon, 03 May 2021 20:56:16 +0000
Message-ID: <121522.r650716767@nixpkgs.nixlore.dev>
In-Reply-To: <121522@nixpkgs.nixlore.dev>
References: <121522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121522#pullrequestreview-650716767
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Err actually, I just read over the discussion on the initial PR and I think there is the possibility of runtime issues due to those missing deps. I think we should hold off until it's been tested a little more thoroughly at runtime. I haven't had a chance to try yet.

PR here: https://github.com/NixOS/nixpkgs/pull/85930
