From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Tue, 12 Sep 2023 07:20:27 +0000
Message-ID: <234615.c1715141945@nixpkgs.nixlore.dev>
In-Reply-To: <234615@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#issuecomment-1715141945
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about making mkArray only require the type when creating an empty array?
