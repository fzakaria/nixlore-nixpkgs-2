From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3{8,10}Packages.eventlet broken
Date: Thu, 13 Jan 2022 14:41:11 +0000
Message-ID: <154879.c1012198338@nixpkgs.nixlore.dev>
In-Reply-To: <154879@nixpkgs.nixlore.dev>
References: <154879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154879#issuecomment-1012198338
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So is the test simply flaky, and sometimes succeeds on Hydra? Or if not, shouldn't we exclude the test if it can't be set up properly?
