From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud26: init at 26.0.0beta1
Date: Fri, 27 Jan 2023 12:44:29 +0000
Message-ID: <212912.c1406462369@nixpkgs.nixlore.dev>
In-Reply-To: <212912@nixpkgs.nixlore.dev>
References: <212912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212912#issuecomment-1406462369
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yep, added a new commit for that; it is very much not all there yet, but most of the core stuff is, and I had to bodge `generate.sh` with a `26.0.0` version manually, since the script appears to grab the wrong nixpkgs version, and did not like `26.0.0beta1`

EDIT: thanks @onny for catching the link issue, the fod strikes again.
