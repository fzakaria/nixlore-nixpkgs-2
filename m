From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma5: add excludePackages option
Date: Sun, 12 Jun 2022 13:45:42 +0000
Message-ID: <177389.c1153174505@nixpkgs.nixlore.dev>
In-Reply-To: <177389@nixpkgs.nixlore.dev>
References: <177389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177389#issuecomment-1153174505
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should keep the test. The main difference between my PR and yours is that I tried to make it impossible to remove things that will probably break your setup if removed, which I think is a good idea.
