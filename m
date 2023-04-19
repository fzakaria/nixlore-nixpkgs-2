From: "AtaraxiaSjel" <AtaraxiaSjel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivpn-ui: init at 3.10.14
Date: Wed, 19 Apr 2023 01:05:03 +0000
Message-ID: <226518.c1513981815@nixpkgs.nixlore.dev>
In-Reply-To: <226518@nixpkgs.nixlore.dev>
References: <226518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226518#issuecomment-1513981815
X-GitHub-Login: AtaraxiaSjel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebased, remove patch, change it to substituteInPlace. Also, electron 21 reached EOL, change it to electron 24, works for me without any problems.
