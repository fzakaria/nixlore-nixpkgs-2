From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: Mozilla Location Service Key is missing
Date: Mon, 25 Sep 2023 19:20:27 +0000
Message-ID: <92825.c1734329112@nixpkgs.nixlore.dev>
In-Reply-To: <92825@nixpkgs.nixlore.dev>
References: <92825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92825#issuecomment-1734329112
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are still shown as missing, but we do in fact configure them, and location via MLS works.

The Google API keys are not unlocked for anything useful at this time, see https://github.com/NixOS/nixpkgs/issues/173758.
