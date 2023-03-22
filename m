From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.path.difference: init
Date: Wed, 22 Mar 2023 15:01:22 +0000
Message-ID: <209375.c1479730756@nixpkgs.nixlore.dev>
In-Reply-To: <209375@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375#issuecomment-1479730756
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember we discussed this in the design phase, and both a list-based `difference` as well as that one here can be trivial wrappers around the original one.

So trivial, I'm not sure the second one is even needed.
