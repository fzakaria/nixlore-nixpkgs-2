From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gitrs: init at 0.3.6
Date: Wed, 21 Jun 2023 12:56:40 +0000
Message-ID: <238858.c1600786398@nixpkgs.nixlore.dev>
In-Reply-To: <238858@nixpkgs.nixlore.dev>
References: <238858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238858#issuecomment-1600786398
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the sync looks agressive `sync    Sync fetches a repository if it exists, clones it if it doesn't, and removes it if it exists, but the config no longer has a record for it`. I hope one can supress the autoremove. Other than that, the binary starts
