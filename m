From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapnik: 3.1.0 -> unstable-2022-04-14
Date: Tue, 28 Dec 2021 16:15:34 +0000
Message-ID: <146039.c1002179728@nixpkgs.nixlore.dev>
In-Reply-To: <146039@nixpkgs.nixlore.dev>
References: <146039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146039#issuecomment-1002179728
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda 
Looked a bit into it and unfortunately python-mapnik needs mapnik master. Their include file layout seems to have changed in many places.
Do you need the bump for anything specific?
