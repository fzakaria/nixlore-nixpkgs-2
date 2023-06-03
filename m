From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] banana-vera: init at 1.3.0
Date: Sat, 03 Jun 2023 16:39:03 +0000
Message-ID: <235454.c1575059107@nixpkgs.nixlore.dev>
In-Reply-To: <235454@nixpkgs.nixlore.dev>
References: <235454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235454#issuecomment-1575059107
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is, I'm not sure what the fork really does differently. Looking at the diff, it seems to only change Python and Boost version, but I'm not versed enough into integrating Python into an app, so I'm not sure.

If anyone with more experience can say for sure it's not doing any major changes into this, I guess it's fair to remove the upstream

https://github.com/verateam/vera/compare/master...Epitech:banana-vera:master
