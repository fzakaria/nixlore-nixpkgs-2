From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a way to get the main program of a derivation.
Date: Thu, 09 Sep 2021 07:12:52 +0000
Message-ID: <137032.c915825480@nixpkgs.nixlore.dev>
In-Reply-To: <137032@nixpkgs.nixlore.dev>
References: <137032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137032#issuecomment-915825480
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The absolute path can be as simple as `pkg.mainProgram` after https://github.com/NixOS/nixpkgs/pull/119942 or similar.
