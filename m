From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indi: 1.9.8 -> 2.0.2, fix udev and libraw linking, enable Atik, Pentax and SX driver
Date: Fri, 14 Jul 2023 14:53:20 +0000
Message-ID: <243071.c1635980943@nixpkgs.nixlore.dev>
In-Reply-To: <243071@nixpkgs.nixlore.dev>
References: <243071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243071#issuecomment-1635980943
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, got the PlayerOne and Atik drivers to link correctly and now they are finding their drivers at runtime, also. I will test with my Atik if it actually works now :)
