From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noaa-apt: 1.2.0 -> 1.3.0
Date: Thu, 29 Oct 2020 01:34:17 +0000
Message-ID: <100510.c718303304@nixpkgs.nixlore.dev>
In-Reply-To: <100510@nixpkgs.nixlore.dev>
References: <100510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100510#issuecomment-718303304
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fyi, platforms.all might not be needed for rust packages https://github.com/NixOS/nixpkgs/pull/101745#issuecomment-716413026. Not really cut and dry though so explicit seems good to be on the safe side.
