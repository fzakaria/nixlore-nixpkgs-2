From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] fetchzip: don't error out if the directory inside the archive starts with a .
Date: Thu, 15 Sep 2022 16:41:21 +0000
Message-ID: <191342.c1248351965@nixpkgs.nixlore.dev>
In-Reply-To: <191342@nixpkgs.nixlore.dev>
References: <191342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191342#issuecomment-1248351965
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry, i thought it would cause a mass rebuild because a lot of things use fetchzip, but remembered that fetchurl/zip calls are content addressed. Is there a way to unrequest review?
