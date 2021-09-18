From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lego: OVH DNS-01 is broken for subdomain certification
Date: Sat, 18 Sep 2021 09:28:40 +0000
Message-ID: <138385.c922248057@nixpkgs.nixlore.dev>
In-Reply-To: <138385@nixpkgs.nixlore.dev>
References: <138385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138385#issuecomment-922248057
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds like an upstream bug in Lego to me. Is it tracked there? We don't patch Lego. Only thing we can do is ship a newer version if they fix it.
