From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] self-deploy: Prevent infinite reboot loop
Date: Thu, 01 Dec 2022 17:18:41 +0000
Message-ID: <167240.c1334098906@nixpkgs.nixlore.dev>
In-Reply-To: <167240@nixpkgs.nixlore.dev>
References: <167240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167240#issuecomment-1334098906
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mainly need help with the test requested by @roberth.  I tried to write a test but the test just hangs

Personally, I think this change is safe to merge without the test.  We already used it extensively at my prior job
