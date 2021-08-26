From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Thu, 26 Aug 2021 22:24:48 +0000
Message-ID: <131618.c906783871@nixpkgs.nixlore.dev>
In-Reply-To: <131618@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#issuecomment-906783871
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @maxeaubrey i added the commit from #133543 here
> 
> systemd still builds

This bump also break `refind` which essentially breaks all of our ISOs. What exactly did we test when we initially merged this? Nothing?
