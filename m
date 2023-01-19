From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: make extender available on self-references
Date: Thu, 19 Jan 2023 10:10:46 +0000
Message-ID: <210976.c1396728741@nixpkgs.nixlore.dev>
In-Reply-To: <210976@nixpkgs.nixlore.dev>
References: <210976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210976#issuecomment-1396728741
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The evaluator report is a bit worrying though. +6.20% in cpu time? Let's double check
@ofborg eval

EDIT: that's better.
