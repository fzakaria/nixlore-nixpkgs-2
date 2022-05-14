From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile: fix build
Date: Sat, 14 May 2022 20:05:39 +0000
Message-ID: <173061.c1126803831@nixpkgs.nixlore.dev>
In-Reply-To: <173061@nixpkgs.nixlore.dev>
References: <173061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173061#issuecomment-1126803831
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, lets do it. This is becoming a pain to work around.

I think the bigger behind the scenes issue is that CI testing for Lua stuff isn't getting the job done. I'll like to see the bump to 5.4 again as soon as possible, but the rest of the Lua ecosystem has to work properly for that to be feasible.
