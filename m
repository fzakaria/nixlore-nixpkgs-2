From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Fri, 01 Sep 2023 22:44:14 +0000
Message-ID: <251687.c1703399023@nixpkgs.nixlore.dev>
In-Reply-To: <251687@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#issuecomment-1703399023
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall, an awesome news, but there's some work to do in the NixOS module to get its complexity down IMHO :).

Adopting RFC42 could help drastically here, cutting down NGINX complexity and pushing it on the user might be a good idea here too.

Thank you for doing this and I am available (let's say: starting the 6th) to help you land this.
