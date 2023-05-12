From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains.jdk
Date: Fri, 12 May 2023 12:47:15 +0000
Message-ID: <231341.c1545691954@nixpkgs.nixlore.dev>
In-Reply-To: <231341@nixpkgs.nixlore.dev>
References: <231341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231341#issuecomment-1545691954
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by x86 specific code in https://github.com/NixOS/nixpkgs/pull/196738
