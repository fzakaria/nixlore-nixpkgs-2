From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] python3Packages.pywemo: disable failing test
Date: Tue, 25 May 2021 18:26:35 +0000
Message-ID: <124395.c848110068@nixpkgs.nixlore.dev>
In-Reply-To: <124395@nixpkgs.nixlore.dev>
References: <124395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124395#issuecomment-848110068
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got to say, I don't really understand this new libxml2 2.9.12 behaviour. Seems pretty wrong to me. Edit to answer self: most of this is likely due to https://gitlab.gnome.org/GNOME/libxml2/-/issues/255
