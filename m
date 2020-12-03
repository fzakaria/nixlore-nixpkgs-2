From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bintools-wrapper change causes builds to fail on darwin - ld: Assertion failed
Date: Thu, 03 Dec 2020 22:23:59 +0000
Message-ID: <105573.c738371766@nixpkgs.nixlore.dev>
In-Reply-To: <105573@nixpkgs.nixlore.dev>
References: <105573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105573#issuecomment-738371766
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified reverting the change fixes libmodplug.
