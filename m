From: "tboerger" <tboerger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Jellyseerr
Date: Thu, 10 Nov 2022 15:20:04 +0000
Message-ID: <176432.c1310449677@nixpkgs.nixlore.dev>
In-Reply-To: <176432@nixpkgs.nixlore.dev>
References: <176432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176432#issuecomment-1310449677
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly it's more complicated than I thought. The package is building, but for some reason it's missing sqlite3 on start. Need to figure out why, maybe I will just create a PR including the mackage and ask other packagers for advice.
