From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: User home directory permissions are hardcoded to be 0700
Date: Wed, 30 Nov 2022 15:29:04 +0000
Message-ID: <148013.c1332347985@nixpkgs.nixlore.dev>
In-Reply-To: <148013@nixpkgs.nixlore.dev>
References: <148013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148013#issuecomment-1332347985
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't [users.users.\<name\>.homeMode](https://search.nixos.org/options?show=users.users.%3Cname%3E.homeMode) do that?
