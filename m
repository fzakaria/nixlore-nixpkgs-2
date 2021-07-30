From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/modules: Nicer nice level handling
Date: Fri, 30 Jul 2021 18:03:33 +0000
Message-ID: <122847.c890062786@nixpkgs.nixlore.dev>
In-Reply-To: <122847@nixpkgs.nixlore.dev>
References: <122847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122847#issuecomment-890062786
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Out of curiosity: More discoverable from where? And how (which tools, commands, or else)?

Actually I'm not really aware of any tools that will enumerate the types in the nixpkgs library, I just thought module authors might see a type called `niceness` used in other modules and think "oh, I can use that for my option instead of `types.int`".
