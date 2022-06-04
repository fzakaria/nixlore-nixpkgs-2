From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coq.src can't be built on darwin (UTF-8 file names?)
Date: Sat, 04 Jun 2022 13:40:38 +0000
Message-ID: <176225.c1146614257@nixpkgs.nixlore.dev>
In-Reply-To: <176225@nixpkgs.nixlore.dev>
References: <176225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176225#issuecomment-1146614257
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you think `fetchzip` works correctly on linux? I find `deps/αβ` -> `deps/#U03b1#U03b2` translation as very odd. Is it broken too?
