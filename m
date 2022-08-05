From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/*: more option docs conversions
Date: Fri, 05 Aug 2022 15:16:01 +0000
Message-ID: <185056.c1206572049@nixpkgs.nixlore.dev>
In-Reply-To: <185056@nixpkgs.nixlore.dev>
References: <185056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185056#issuecomment-1206572049
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added a revert of 52b0ad17e3727fe0c3ca028787128ede5fb86352 because it caused https://github.com/NixOS/nixos-search/issues/513 and is no longer necessary with the optimizations of the first commit. cc @ncfavier
