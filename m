From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blesh: 2022-07-29 -> 0.3.4
Date: Tue, 04 Apr 2023 13:27:50 +0000
Message-ID: <224617.c1495974319@nixpkgs.nixlore.dev>
In-Reply-To: <224617@nixpkgs.nixlore.dev>
References: <224617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224617#issuecomment-1495974319
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Please check if typing [ -z aaa ] make "[ command not found" output suddenly.

I tested it on Darwin and seems to work, it doesn't throw the `[ command not found`
