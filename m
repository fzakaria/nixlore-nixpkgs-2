From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scenic-view: use jdk11
Date: Sun, 28 Aug 2022 07:29:00 +0000
Message-ID: <179587.c1229398298@nixpkgs.nixlore.dev>
In-Reply-To: <179587@nixpkgs.nixlore.dev>
References: <179587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179587#issuecomment-1229398298
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During building I recognized that jdk11 and jdk17 is downloaded. I guess gradle default to jdk17. Maybe it would be useful to build with jdk11 as well.
