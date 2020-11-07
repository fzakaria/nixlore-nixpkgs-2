From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideCabal does not modify the .env attribute
Date: Sat, 07 Nov 2020 09:19:44 +0000
Message-ID: <103065.c723422263@nixpkgs.nixlore.dev>
In-Reply-To: <103065@nixpkgs.nixlore.dev>
References: <103065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103065#issuecomment-723422263
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops! I should have been using `addBuildTools` instead of `addBuildDepends`!
