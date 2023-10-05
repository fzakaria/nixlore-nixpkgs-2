From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncthingtray: 1.4.6 -> 1.4.7
Date: Thu, 05 Oct 2023 08:26:08 +0000
Message-ID: <258796.c1748364135@nixpkgs.nixlore.dev>
In-Reply-To: <258796@nixpkgs.nixlore.dev>
References: <258796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258796#issuecomment-1748364135
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @delroth . I'm using ofborg to test whether I haven't broke syncthingtray-minimal's build on Darwin. I pushed a fix for it now.

@ofborg build syncthingtray-minimal
