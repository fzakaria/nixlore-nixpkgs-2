From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fdroidserver: use ruamel.yaml 0.17.21
Date: Mon, 11 Sep 2023 17:10:58 +0000
Message-ID: <254518.c1714277257@nixpkgs.nixlore.dev>
In-Reply-To: <254518@nixpkgs.nixlore.dev>
References: <254518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254518#issuecomment-1714277257
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm personally of the opinion that packages should be at the version they're most useful at. If the only valid use-case is to check upstream f-droid (who use master), then we might want this tool to use something fresher than the latest release.

I can't speak for others on this matter though.
