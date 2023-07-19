From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jupyter extensions
Date: Wed, 19 Jul 2023 06:23:02 +0000
Message-ID: <243220.c1641487992@nixpkgs.nixlore.dev>
In-Reply-To: <243220@nixpkgs.nixlore.dev>
References: <243220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243220#issuecomment-1641487992
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 what you want to say is that tests are currently not detected and thus not ran, right ?
Do you want me to create a PR to explicitly set `doCheck = false` for all of them ?
