From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: androidenv with option "composeAndroidPackages.cmdLineToolsVersion = "10.0-rc04""
Date: Sat, 12 Aug 2023 16:02:25 +0000
Message-ID: <247436.c1675978537@nixpkgs.nixlore.dev>
In-Reply-To: <247436@nixpkgs.nixlore.dev>
References: <247436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247436#issuecomment-1675978537
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odd! What if removing `android-studio` from the `buildInputs` list, and trying it again, just for testing the branch, of course. For a real life scenario, that you need the Android Studio, I have no clue!
