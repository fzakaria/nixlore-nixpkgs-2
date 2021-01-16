From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox: about:crashes don't work
Date: Sat, 16 Jan 2021 19:22:53 +0000
Message-ID: <107889.c761619197@nixpkgs.nixlore.dev>
In-Reply-To: <107889@nixpkgs.nixlore.dev>
References: <107889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107889#issuecomment-761619197
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it to build, on a second attempt 🤷🏽   Anyway, I don't think it will be that easy to actually use the reporter.  For example, I don't think our default build keeps debugging symbols, and I don't expect it can really report anything useful without them.
