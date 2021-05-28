From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add himalaya Vim plugin
Date: Fri, 28 May 2021 13:58:30 +0000
Message-ID: <124512.c850438915@nixpkgs.nixlore.dev>
In-Reply-To: <124512@nixpkgs.nixlore.dev>
References: <124512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124512#issuecomment-850438915
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toastal I think it is ok to use  `if v:false` here, because `himalaya` is in the dependency list.
