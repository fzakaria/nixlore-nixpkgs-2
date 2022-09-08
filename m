From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deno no longer working on darwin due to tinycc being broken
Date: Thu, 08 Sep 2022 14:14:27 +0000
Message-ID: <181982.c1240777181@nixpkgs.nixlore.dev>
In-Reply-To: <181982@nixpkgs.nixlore.dev>
References: <181982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181982#issuecomment-1240777181
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd pretty much given up on trying to make tinycc build properly on darwin but as a last-ditch effort I tried just building the static lib on it's own and to my surprise it worked just fine
