From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calls: 0.2.0 -> 0.3.1, callaudiod: 0.0.4 -> 0.1.0
Date: Tue, 02 Mar 2021 22:19:34 +0000
Message-ID: <114879.c789261374@nixpkgs.nixlore.dev>
In-Reply-To: <114879@nixpkgs.nixlore.dev>
References: <114879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114879#issuecomment-789261374
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I got around to running this app on my pinephone and realized `evolution-data-server` needs to be built with phone number support for calls to match contacts. 

So should I add phone number support to evolution-data-server by default or make it optional and override evolution-data-server just for calls.
