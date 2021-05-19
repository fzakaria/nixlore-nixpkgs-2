From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: fix getting a location if the computer has no wifi
Date: Wed, 19 May 2021 07:47:10 +0000
Message-ID: <123593.c843839152@nixpkgs.nixlore.dev>
In-Reply-To: <123593@nixpkgs.nixlore.dev>
References: <123593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123593#issuecomment-843839152
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. Looks safe, but I wonder if it has some interesting way of breaking WebKitGTK just before the branch-off (please remind me after branch-off if this is not merged by then)
