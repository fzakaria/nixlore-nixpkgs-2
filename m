From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.matplotlib: 3.4.2 -> 3.4.3
Date: Thu, 19 Aug 2021 05:54:02 +0000
Message-ID: <134761.c901631013@nixpkgs.nixlore.dev>
In-Reply-To: <134761@nixpkgs.nixlore.dev>
References: <134761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134761#issuecomment-901631013
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should target staging

Why staging and not master? My understanding (from https://github.com/NixOS/rfcs/blob/master/rfcs/0026-staging-workflow.md#detailed-design) was that master should be targeted for small changes, and staging should be targeted for changes that result in mass rebuilds.
