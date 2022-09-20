From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rustc.x86_64-darwin` presumably failing on M1 machines
Date: Tue, 20 Sep 2022 21:43:38 +0000
Message-ID: <162137.c1252946434@nixpkgs.nixlore.dev>
In-Reply-To: <162137@nixpkgs.nixlore.dev>
References: <162137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162137#issuecomment-1252946434
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, but this is a log. Stack trace will have a sections described in https://developer.apple.com/documentation/xcode/examining-the-fields-in-a-crash-report, it will show names of the functions that were called prior to he crash and hexadecimal numbers for the saved execution pointer addresses.
