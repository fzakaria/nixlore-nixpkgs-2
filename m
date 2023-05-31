From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gitlab: 15.11.6 -> 16.0.1
Date: Wed, 31 May 2023 20:04:04 +0000
Message-ID: <233904.c1570866013@nixpkgs.nixlore.dev>
In-Reply-To: <233904@nixpkgs.nixlore.dev>
References: <233904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233904#issuecomment-1570866013
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt @RaitoBezarius  This will have to be backported to 23.05, since 15.x is not provided with security updates for the whole duration of the 23.05 release cycle, and I would say this is possible according to the backporting criteria `Security critical applications (E.g. firefox)`.

However how do 23.05 release notes entries work at this point?
