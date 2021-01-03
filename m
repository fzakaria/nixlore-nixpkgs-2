From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigbee2mqtt: 1.16.2 -> 1.17.0
Date: Sun, 03 Jan 2021 11:54:15 +0000
Message-ID: <108130.c753605866@nixpkgs.nixlore.dev>
In-Reply-To: <108130@nixpkgs.nixlore.dev>
References: <108130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108130#issuecomment-753605866
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted in aaf4dddc1d557457e5f405c3cb6d2d5ea12d1068 because of an infinite recursion.
