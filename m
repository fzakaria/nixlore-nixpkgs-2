From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird*: 91.11.0 -> 102.0
Date: Wed, 29 Jun 2022 12:50:27 +0000
Message-ID: <179510.c1169940566@nixpkgs.nixlore.dev>
In-Reply-To: <179510@nixpkgs.nixlore.dev>
References: <179510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179510#issuecomment-1169940566
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commits are backwards. Instead of updating 91.11.0 to 102.0 and then reiniting 91.11.0 you should just init 102.0.
