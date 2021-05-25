From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.Nikola: disable failing test
Date: Tue, 25 May 2021 18:41:10 +0000
Message-ID: <124320.c848135496@nixpkgs.nixlore.dev>
In-Reply-To: <124320@nixpkgs.nixlore.dev>
References: <124320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124320#issuecomment-848135496
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also testing on darwin - `Nikola` is marked as broken on darwin but if I remove that it fails due to depending on `watchdog`.
