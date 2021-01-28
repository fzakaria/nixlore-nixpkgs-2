From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] chromium,google-chrome: Mark as insecure
Date: Thu, 28 Jan 2021 13:02:08 +0000
Message-ID: <110953.c769037338@nixpkgs.nixlore.dev>
In-Reply-To: <110953@nixpkgs.nixlore.dev>
References: <110953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110953#issuecomment-769037338
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we could add a message to EOLed releases (with `trace`), so that the user is informed that the release contains known vulnerabilities every time they evaluate nixpkgs?
