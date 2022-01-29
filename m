From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-swag: enable automatic updating by r-ryantm
Date: Sat, 29 Jan 2022 05:21:45 +0000
Message-ID: <156811.c1024838354@nixpkgs.nixlore.dev>
In-Reply-To: <156811@nixpkgs.nixlore.dev>
References: <156811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156811#issuecomment-1024838354
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobby285271 the reason I created my original PR (https://github.com/NixOS/nixpkgs/pull/137590) was because version 1.6.7 was back then already quite old. My PR updated it to 1.7.1 and looks like it already 1.7.8 is the latest version. This tool is used for generating swagger and most developers who would use it would likely want the latest version.

I added the update script hoping it would keep it up to date for the future.
