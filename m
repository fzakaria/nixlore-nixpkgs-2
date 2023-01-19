From: "wsx-udscbt" <wsx-udscbt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: (Pop!_OS) COSMIC Epoch Desktop Environment
Date: Thu, 19 Jan 2023 09:14:09 +0000
Message-ID: <199563.c1396658627@nixpkgs.nixlore.dev>
In-Reply-To: <199563@nixpkgs.nixlore.dev>
References: <199563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199563#issuecomment-1396658627
X-GitHub-Login: wsx-udscbt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't got much progress yet, but thanks for the ideas!
Currently for individual components only the binary is built, and there are systemd unit files and desktop icons in the upstream repos that are not yet copied to the output.
As you suggested, the immediate next step is to also package those artifacts together into each components.
