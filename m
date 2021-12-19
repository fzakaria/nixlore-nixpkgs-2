From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building nixpkgs.icoutils on darwin fails
Date: Sun, 19 Dec 2021 17:00:45 +0000
Message-ID: <151338.c997425654@nixpkgs.nixlore.dev>
In-Reply-To: <151338@nixpkgs.nixlore.dev>
References: <151338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151338#issuecomment-997425654
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I think this would not be a problem on x86_64-darwin. I suppose the aarch64-darwin may use a different definition for Libsystem.

cc @thefloweringash
