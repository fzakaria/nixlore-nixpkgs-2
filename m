From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscodium: 1.67.2 -> 1.68.0
Date: Fri, 10 Jun 2022 14:11:00 +0000
Message-ID: <177111.c1152404757@nixpkgs.nixlore.dev>
In-Reply-To: <177111@nixpkgs.nixlore.dev>
References: <177111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177111#issuecomment-1152404757
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah the test failure is related to https://github.com/NixOS/nixpkgs/pull/171280
@ofborg build nixosTests.allDrivers.vscodium
