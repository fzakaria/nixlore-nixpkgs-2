From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.devito: fix darwin build
Date: Mon, 10 Oct 2022 00:43:44 +0000
Message-ID: <192156.c1272669988@nixpkgs.nixlore.dev>
In-Reply-To: <192156@nixpkgs.nixlore.dev>
References: <192156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192156#issuecomment-1272669988
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AtilaSaraiva They're timing out on ofborg because it's a long build on emulated darwin. Locally I tested and they work. If you ran into some issues, please let me know and I'll look into it.
