From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elixir and Erlang RELEASE_COOKIE: let's reach consensus on what to do to fix the current mess
Date: Thu, 05 May 2022 07:15:32 +0000
Message-ID: <166229.c1118243197@nixpkgs.nixlore.dev>
In-Reply-To: <166229@nixpkgs.nixlore.dev>
References: <166229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166229#issuecomment-1118243197
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see no compelling reason why we shouldn't simply wrap all mix release builds.

We potentially could add a CLI flag to `mix release` and try to upstream that.

----------------------------------------------

Adding a wrapper is also fine by me.
