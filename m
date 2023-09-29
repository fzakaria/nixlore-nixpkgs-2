From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] transmission, transmission_4: set mainProgram and restore nixosTests
Date: Fri, 29 Sep 2023 21:17:07 +0000
Message-ID: <256866.c1741498757@nixpkgs.nixlore.dev>
In-Reply-To: <256866@nixpkgs.nixlore.dev>
References: <256866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256866#issuecomment-1741498757
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it will be less confusing and inline with other distributions, to have 4 as default.

It might also delete people’s data unless they are aware of the bug and switch to `transmission_3` before running transmission.
