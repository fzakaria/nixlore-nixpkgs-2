From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.weasyprint: disable failing tests
Date: Wed, 11 May 2022 10:12:20 +0000
Message-ID: <172459.c1123508832@nixpkgs.nixlore.dev>
In-Reply-To: <172459@nixpkgs.nixlore.dev>
References: <172459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172459#issuecomment-1123508832
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh... It is segfaulting in `aarch64-darwin`  but it is working in other platforms. So I think we can go and merge this.
