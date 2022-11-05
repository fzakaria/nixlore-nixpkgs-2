From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.05] wireshark: 3.6.5 -> 3.6.9
Date: Sat, 05 Nov 2022 13:52:28 +0000
Message-ID: <199697.c1304550688@nixpkgs.nixlore.dev>
In-Reply-To: <199697@nixpkgs.nixlore.dev>
References: <199697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199697#issuecomment-1304550688
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

master is going to be bumped to 4.0.1 in #198120 

I'm not sure if bumping to > 4.0 is fine for 22.05. The list of changes is quite extensive and there are breaking API changes for extensions https://www.wireshark.org/news/20221004.html#_major_api_changes
