From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.linuxBuilder: Allow specifying different guest architectures
Date: Sat, 07 Oct 2023 12:53:39 +0000
Message-ID: <258502.r1663051594@nixpkgs.nixlore.dev>
In-Reply-To: <258502@nixpkgs.nixlore.dev>
References: <258502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258502#pullrequestreview-1663051594
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we specify system using `nixpkgs.hostPlatform` this would allow consumers to easily override it using the module system
