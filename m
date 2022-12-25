From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nasm: 2.15.05 -> 2.16.01
Date: Sun, 25 Dec 2022 16:53:08 +0000
Message-ID: <207292.c1364709085@nixpkgs.nixlore.dev>
In-Reply-To: <207292@nixpkgs.nixlore.dev>
References: <207292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207292#issuecomment-1364709085
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are correct, I have been mislead by the outdated CPE associated with the CVE. Removing the Security flag.

The x86_64 Darwin failure does not seem to be related to the change itself.
