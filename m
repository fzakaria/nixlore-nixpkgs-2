From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oauth2_proxy systemd service needs dependency on network-online.target
Date: Tue, 14 May 2024 01:13:21 +0000
Message-ID: <188764.c2109088376@nixpkgs.nixlore.dev>
In-Reply-To: <188764@nixpkgs.nixlore.dev>
References: <188764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188764#issuecomment-2109088376
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wired up the systemd readiness protocol for keycloak a while back, but it hasn't been merged. Needs a reviewer. 
 https://github.com/NixOS/nixpkgs/pull/250638
