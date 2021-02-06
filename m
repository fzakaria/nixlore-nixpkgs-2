From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: *FlagsArray do not work as people expect them to
Date: Sat, 06 Feb 2021 10:42:16 +0000
Message-ID: <112054.c774444745@nixpkgs.nixlore.dev>
In-Reply-To: <112054@nixpkgs.nixlore.dev>
References: <112054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112054#issuecomment-774444745
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be fixed in `buildGoModule` code, and nebula "fix" is to be reverted.
