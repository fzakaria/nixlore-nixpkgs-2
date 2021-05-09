From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.b2sdk: 1.6.0 -> 1.7.0
Date: Sun, 09 May 2021 00:42:09 +0000
Message-ID: <122138.c835598287@nixpkgs.nixlore.dev>
In-Reply-To: <122138@nixpkgs.nixlore.dev>
References: <122138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122138#issuecomment-835598287
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is good on darwin, but the build was broken on darwin in a different way before your PR, I'm not sure if your PR layered a new break on top of it, or switched it, I will check now.
