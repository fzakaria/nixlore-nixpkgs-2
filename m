From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graph-easy: change pname to graph-easy
Date: Mon, 24 Apr 2023 17:11:11 +0000
Message-ID: <227938.c1520541723@nixpkgs.nixlore.dev>
In-Reply-To: <227938@nixpkgs.nixlore.dev>
References: <227938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227938#issuecomment-1520541723
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NobbZ That's what they did initially. They changed the pname instead at my request.

Reasoning is that the attribute name is `pkgs.graph-easy` and it's not a `pearlPackage`.
