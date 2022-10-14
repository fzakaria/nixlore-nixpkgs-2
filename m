From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pihole-ftl: init at 5.8.1
Date: Fri, 14 Oct 2022 22:49:10 +0000
Message-ID: <108055.c1279557355@nixpkgs.nixlore.dev>
In-Reply-To: <108055@nixpkgs.nixlore.dev>
References: <108055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108055#issuecomment-1279557355
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would really like to get pihole into nixpkgs but I think it won't be easy and almost not feasible because it assumes almost everywhere writable FHS directories like https://github.com/pi-hole/pi-hole/blob/master/advanced/Scripts/piholeLogFlush.sh
