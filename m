From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: document what `scriptArgs` is for
Date: Fri, 23 Dec 2022 10:27:55 +0000
Message-ID: <207268.c1363825514@nixpkgs.nixlore.dev>
In-Reply-To: <207268@nixpkgs.nixlore.dev>
References: <207268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207268#issuecomment-1363825514
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pennae that would require changing the manpage syntax to something like `[systemd.unit(5)]`, unless i'm misunderstanding? But then other documents would have to append the footer everywhere, which seems burdensome, unless there's an easy way to do that with pandoc?
