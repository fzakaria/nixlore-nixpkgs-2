From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql_jdbc: 5.1.59 -> 8.0.31
Date: Thu, 01 Dec 2022 16:37:10 +0000
Message-ID: <203662.c1334042298@nixpkgs.nixlore.dev>
In-Reply-To: <203662@nixpkgs.nixlore.dev>
References: <203662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203662#issuecomment-1334042298
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fine by me but TBH it means that basically all the dependents are kinda broken already when they connect to a MySQL DB (especially since MySQL 5.7 was dropped).
