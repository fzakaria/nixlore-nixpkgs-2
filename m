From: "isti115" <isti115@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vieb: 7.2.0 -> 9.5.0
Date: Thu, 25 Aug 2022 18:16:06 +0000
Message-ID: <184119.c1227609109@nixpkgs.nixlore.dev>
In-Reply-To: <184119@nixpkgs.nixlore.dev>
References: <184119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184119#issuecomment-1227609109
X-GitHub-Login: isti115
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and launches correctly for me, but executing `:version` outputs `Vieb 20.0.1` instead of `Vieb 9.0.0`. :thinking: 
I guess that it retrieves the Electron version instead of the actual app version for some reason?
