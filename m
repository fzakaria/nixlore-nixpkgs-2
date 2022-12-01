From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vivado: init at 2017.2
Date: Thu, 01 Dec 2022 23:19:12 +0000
Message-ID: <93436.c1334571200@nixpkgs.nixlore.dev>
In-Reply-To: <93436@nixpkgs.nixlore.dev>
References: <93436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93436#issuecomment-1334571200
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a simple attempt to migrate builder.sh into default.nix. Builds fine, although I haven't tested the vivado binary since I'm running into [this](https://github.com/NixOS/nixpkgs/issues/170897) at the moment.
