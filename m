From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iris-cli: init at 0.1
Date: Wed, 02 Aug 2023 12:00:29 +0000
Message-ID: <246726.c1662081225@nixpkgs.nixlore.dev>
In-Reply-To: <246726@nixpkgs.nixlore.dev>
References: <246726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246726#issuecomment-1662081225
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Already made a pr for lexbor in #246613

iris-cli needs this specific version, later will break it, perhaps we'd work on some version pinning in your PR after the fact?

Having a program dependent on lexbor will also serve as a “test” for lexbor.
