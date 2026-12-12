From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kdePackages.itinerary
Date: Sat, 12 Dec 2026 20:06:15 +0000
Message-ID: <590210.c7658928768@nixpkgs.nixlore.dev>
In-Reply-To: <590210@nixpkgs.nixlore.dev>
References: <590210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590210#issuecomment-7658928768
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a build failure, this is an eval failure, and you have to either allow the insecure package or wait for KDE upstream to remove the dependency.
