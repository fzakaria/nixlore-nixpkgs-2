From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crater: init at 6.0.6
Date: Thu, 10 Nov 2022 14:42:50 +0000
Message-ID: <200379.c1310396535@nixpkgs.nixlore.dev>
In-Reply-To: <200379@nixpkgs.nixlore.dev>
References: <200379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200379#issuecomment-1310396535
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, a scripted workaround that replaces these references in the database by brute force for sqlite was written here https://github.com/NixOS/nixpkgs/pull/141822#issuecomment-986750754

But the right way to fix this is by fixing it upstream or patching the code.
