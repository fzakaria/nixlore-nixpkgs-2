From: "ngkz" <ngkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] softether: update (including multiple security fix), multple module bug fixes, optional regional-lockout removing patch
Date: Thu, 28 Dec 2023 05:59:15 +0000
Message-ID: <248287.c1870850998@nixpkgs.nixlore.dev>
In-Reply-To: <248287@nixpkgs.nixlore.dev>
References: <248287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248287#issuecomment-1870850998
X-GitHub-Login: ngkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebased and marked darwin as broken because the build fails with multiple errors and i coulndn't fix this without macOS installation.

it looks like the darwin build needs cherry-picking multiple patches from the development version
