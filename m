From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.datatable: mark broken
Date: Thu, 12 May 2022 17:51:46 +0000
Message-ID: <172714.c1125270188@nixpkgs.nixlore.dev>
In-Reply-To: <172714@nixpkgs.nixlore.dev>
References: <172714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172714#issuecomment-1125270188
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of https://github.com/NixOS/nixpkgs/pull/172633 but also that commit breaks datatable unconditionally, and I thought it was working for python 3.9 (since python39Packages.xgboost succeeds)
