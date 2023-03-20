From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slimserver: 7.9.2 -> 8.3.1
Date: Mon, 20 Mar 2023 20:08:06 +0000
Message-ID: <218674.c1476861850@nixpkgs.nixlore.dev>
In-Reply-To: <218674@nixpkgs.nixlore.dev>
References: <218674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218674#issuecomment-1476861850
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I am no longer using slimserver, I will remove myself as maintainer. I am of course more than happy if you want to take over :-)

If I have seen this correctly, this updates slimserver and uses the bundled CPAN copies from slimserver instead of the ones in nixpkgs. During the initial packaging using the bundled CPAN libraries caused trouble, but if it works nowadays that might be the easier path.
