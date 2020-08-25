From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin: 10.6.2 -> 10.6.3
Date: Tue, 25 Aug 2020 01:36:05 +0000
Message-ID: <95889.c679451060@nixpkgs.nixlore.dev>
In-Reply-To: <95889@nixpkgs.nixlore.dev>
References: <95889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95889#issuecomment-679451060
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out upstream's download URL layout has changed, so this has stopped building: #96221 is the fix.
