From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 1.2.1 -> 1.3.0
Date: Mon, 14 Feb 2022 03:01:19 +0000
Message-ID: <159136.c1038575794@nixpkgs.nixlore.dev>
In-Reply-To: <159136@nixpkgs.nixlore.dev>
References: <159136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159136#issuecomment-1038575794
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks like this broke darwin because of a missing framework (Foundation), I'm going to try to make a PR soon hopefully.
