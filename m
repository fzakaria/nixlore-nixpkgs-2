From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: remove overuses of `with lib;`
Date: Sat, 09 Mar 2024 02:11:48 +0000
Message-ID: <208242.c1986693879@nixpkgs.nixlore.dev>
In-Reply-To: <208242@nixpkgs.nixlore.dev>
References: <208242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-1986693879
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a branch with all the top-level `with lib;` instances removed: https://github.com/philiptaron/nixpkgs/tree/remove-toplevel-with-lib

The only question now is how to get it merged. I'm thinking PR by PR currently.
