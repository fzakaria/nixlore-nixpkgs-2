From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cryptpad: 3.20.1 -> 4.9.0
Date: Mon, 09 Aug 2021 22:49:28 +0000
Message-ID: <133202.c895601647@nixpkgs.nixlore.dev>
In-Reply-To: <133202@nixpkgs.nixlore.dev>
References: <133202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133202#issuecomment-895601647
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the formatting.
`nixpkgs-fmt` was a tool that was made specifically for this. But yes, it's not official that this will be the tool chosen. I feel it's better to choose one formatter. Feel free to skip if you feel like it.

So I believe what is left is just checking where those override of insecure bootstrap and jquery come from, correct?
