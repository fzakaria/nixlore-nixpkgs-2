From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet-sdk: fix elf auto patching, add tests, misc cleanup
Date: Sun, 11 Sep 2022 15:50:48 +0000
Message-ID: <190803.c1242992116@nixpkgs.nixlore.dev>
In-Reply-To: <190803@nixpkgs.nixlore.dev>
References: <190803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190803#issuecomment-1242992116
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build dotnetCorePackages.sdk_3_1 dotnetCorePackages.sdk_5_0 dotnetCorePackages.sdk_6_0 dotnetCorePackages.sdk_7_0 omnisharp-roslyn
