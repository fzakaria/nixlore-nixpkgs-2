From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk+: refactor name
Date: Thu, 05 Nov 2020 08:46:00 +0000
Message-ID: <100947.c722233291@nixpkgs.nixlore.dev>
In-Reply-To: <100947@nixpkgs.nixlore.dev>
References: <100947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100947#issuecomment-722233291
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also removed the passthru on staging (64b75ad5c0f) since GTK2 is unmaintained upstream and there will not be any future updates.
