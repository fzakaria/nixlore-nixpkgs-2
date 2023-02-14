From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: fix build parallelism
Date: Tue, 14 Feb 2023 12:33:13 +0000
Message-ID: <216163.c1429677348@nixpkgs.nixlore.dev>
In-Reply-To: <216163@nixpkgs.nixlore.dev>
References: <216163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216163#issuecomment-1429677348
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the amount of rebuilds, should this go through staging? Changes to `nss` that trigger a rebuild like this seem to usually do.
