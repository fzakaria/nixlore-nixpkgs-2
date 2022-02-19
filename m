From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] nats-server: add patch for CVE-2022-24450
Date: Sat, 19 Feb 2022 01:00:21 +0000
Message-ID: <160521.c1045468834@nixpkgs.nixlore.dev>
In-Reply-To: <160521@nixpkgs.nixlore.dev>
References: <160521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160521#issuecomment-1045468834
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is not how stable branches work. Continually choosing the latest version of everything is called `nixos-unstable`, and users are free to use that if that's what they want. They're even free to mix & match packages from both branches.

90% of projects "don't support" anything other than the absolute latest versions of everything, but luckily software doesn't magically stop working a two months after its release, because trying to run a system on such a bleeding edge foundation would be impossible.
