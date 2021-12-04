From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnDeps: git fetch not working on specific lockfile
Date: Sat, 04 Dec 2021 07:26:16 +0000
Message-ID: <144200.c985984272@nixpkgs.nixlore.dev>
In-Reply-To: <144200@nixpkgs.nixlore.dev>
References: <144200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144200#issuecomment-985984272
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The undefined part should be fixed by https://github.com/NixOS/nixpkgs/pull/119522 by preferring `integrity`.
