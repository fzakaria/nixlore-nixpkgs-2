From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lispPackages: fix darwin builds
Date: Tue, 25 May 2021 17:50:58 +0000
Message-ID: <124402.c848086954@nixpkgs.nixlore.dev>
In-Reply-To: <124402@nixpkgs.nixlore.dev>
References: <124402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124402#issuecomment-848086954
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently. For now, I have only tested with cl-cffi-gtk-gdk because I need it, but I don't know what was the last build results for darwin.

I am currently running nixpkgs-review and I have 310 built packages with 3 fail for now. I am investigating these 3 to see if I can fix those.
