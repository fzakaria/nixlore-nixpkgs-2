From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systembus-notify: introduce module
Date: Mon, 12 Jul 2021 15:12:34 +0000
Message-ID: <130003.c878361694@nixpkgs.nixlore.dev>
In-Reply-To: <130003@nixpkgs.nixlore.dev>
References: <130003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130003#issuecomment-878361694
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried sending 10000 messages as quickly as possible and that makes plasma hang. So yeah, this isn't great if you don't trust the users.
