From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform: 0.12.29 -> 0.12.30, 0.13.5 -> 0.13.6, 0.14.3 -> 0.14.4
Date: Thu, 14 Jan 2021 10:37:15 +0000
Message-ID: <108604.c760110625@nixpkgs.nixlore.dev>
In-Reply-To: <108604@nixpkgs.nixlore.dev>
References: <108604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108604#issuecomment-760110625
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please always backport these changes to the latest stable version.
Terraform is very picky about even minor version changes, so having an outdated version in stabel is really not an option if you work in a team. Thanks.
