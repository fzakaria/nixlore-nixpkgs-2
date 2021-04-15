From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3: add rebar3WithPlugins
Date: Thu, 15 Apr 2021 02:42:19 +0000
Message-ID: <119452.c820015871@nixpkgs.nixlore.dev>
In-Reply-To: <119452@nixpkgs.nixlore.dev>
References: <119452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119452#issuecomment-820015871
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to say, I don't use erlang, so I can't really produce valuable feedback on the general direction. I don't see anything that jumps out to me.
I'm sure you are aware of previous attempts at packing erlang-ls https://github.com/hauleth/nix-elixir/blob/master/lib/erlang-ls.nix
It seems to be just using rebar3relx, maybe you want to replace this as well? 

Incidentally, you seem to be interested in nix and erlang, would you be interested in being part of the beam maintainers list? You can safely ignore Elixir related stuff if you're not interested and just focus on erlang stuff. As far as I know you would be the only erlang member active, so I don't think there would be too much extra work involved. That being said, no problem if you have other things to do.

@hauleth you might be interested in this.

@balsoft perhaps you know people in the nix community that use erlang and that this would be relevant to?
