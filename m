From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [20.09] Plasma 5: Revert to Qt 5.12
Date: Sun, 27 Sep 2020 12:00:45 +0000
Message-ID: <97524.c699626204@nixpkgs.nixlore.dev>
In-Reply-To: <97524@nixpkgs.nixlore.dev>
References: <97524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97524#issuecomment-699626204
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt 5.13 is not an LTS release and we are outside its support window. The affected packages will be supported by upgrading to Qt 5.15.
