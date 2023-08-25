From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gokrazy: init at unstable-2023-08-12
Date: Fri, 25 Aug 2023 08:10:55 +0000
Message-ID: <251277.c1692950190@nixpkgs.nixlore.dev>
In-Reply-To: <251277@nixpkgs.nixlore.dev>
References: <251277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251277#issuecomment-1692950190
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the attribute name of this should be `gokrazy` because `gok` is only the (short) name of the binary and that can be changed with `mainProgram = "gok";` in the meta attribute.
