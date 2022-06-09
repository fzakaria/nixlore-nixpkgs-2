From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma-engines: 3.14.0 -> 3.15.1
Date: Thu, 09 Jun 2022 20:42:45 +0000
Message-ID: <177058.c1151601562@nixpkgs.nixlore.dev>
In-Reply-To: <177058@nixpkgs.nixlore.dev>
References: <177058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177058#issuecomment-1151601562
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pimeys As there are tests now it is possible to automate the upgrade process (so you don't have to manually do it yourself). An update script is necessary to update the two packages at once and keep version in sync. But should be simple. It's just a suggestion.
