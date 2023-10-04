From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krb5: 1.20.1 -> 1.21.2
Date: Wed, 04 Oct 2023 18:25:08 +0000
Message-ID: <255483.c1747421923@nixpkgs.nixlore.dev>
In-Reply-To: <255483@nixpkgs.nixlore.dev>
References: <255483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255483#issuecomment-1747421923
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly, but why is it trying to link the actual framework binary? It should be using a tbd file.
