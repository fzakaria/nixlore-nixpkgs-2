From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: module init
Date: Tue, 07 Mar 2023 12:32:44 +0000
Message-ID: <219906.c1458093864@nixpkgs.nixlore.dev>
In-Reply-To: <219906@nixpkgs.nixlore.dev>
References: <219906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219906#issuecomment-1458093864
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for explaining, I will add Rules. That make sense and helped to understand Systemd better ^^
Wouldn't it make sense to add a check to the ci that gives a warning and maybe even links to documentation describing why that might be an issue, or even an nixos option that allows a service to be an insecure systemd service?
