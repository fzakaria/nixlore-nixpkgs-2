From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avro-python3: Add missing dependencies
Date: Tue, 06 Oct 2020 17:06:20 +0000
Message-ID: <99397.c704418892@nixpkgs.nixlore.dev>
In-Reply-To: <99397@nixpkgs.nixlore.dev>
References: <99397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99397#issuecomment-704418892
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for this package, python is in the name, but for others there's a `pkgconfig` and a `python3Packages.pkgconfig` and they do point to different packages
