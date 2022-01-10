From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.types.*.check`: return a message
Date: Mon, 10 Jan 2022 09:54:33 +0000
Message-ID: <154178.c1008703976@nixpkgs.nixlore.dev>
In-Reply-To: <154178@nixpkgs.nixlore.dev>
References: <154178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154178#issuecomment-1008703976
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will also simplify testing, as the exceptions only occur in an optional utility function.
