From: "hauleth" <hauleth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebar3 build failing with erlangR23
Date: Tue, 12 Jan 2021 09:05:15 +0000
Message-ID: <104842.c758513024@nixpkgs.nixlore.dev>
In-Reply-To: <104842@nixpkgs.nixlore.dev>
References: <104842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104842#issuecomment-758513024
X-GitHub-Login: hauleth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I have noticed it. Now the bug is in elixir-lang/elixir#10517 and it will be fixed in 1.12, I do not know if it is possible to back port it to 1.11. I need to dig a little about that one.
