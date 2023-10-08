From: "nixdrin" <nixdrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtimelog: unstable-2020-05-16 -> unstable-2023-10-05 & cleanup
Date: Sun, 08 Oct 2023 10:46:31 +0000
Message-ID: <259395.c1751995200@nixpkgs.nixlore.dev>
In-Reply-To: <259395@nixpkgs.nixlore.dev>
References: <259395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259395#issuecomment-1751995200
X-GitHub-Login: nixdrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@akgrant43 @oxzi Thanks for the review! I pushed an extra commit to fix the formatting of the `buildInputs` line. I think the rest of the file should be fine.

I made the changes in this PR because I wanted to try out gtimelog but it was somewhat broken in 23.05. If it ends up working well for my use case I'll consider adding myself as maintainer in the future. :)
