From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmdoc: init at 0.9.1
Date: Mon, 21 Mar 2022 02:49:39 +0000
Message-ID: <159599.c1073430929@nixpkgs.nixlore.dev>
In-Reply-To: <159599@nixpkgs.nixlore.dev>
References: <159599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159599#issuecomment-1073430929
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it to build on aarch64-linux. It looks like the tests are segfaulting for some reason that I haven't looked into yet, but I tested the outputted binary and it seems to be working fine.
