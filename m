From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] u001-font: init at unstable-2016-08-01
Date: Fri, 01 Jul 2022 04:06:48 +0000
Message-ID: <179732.rc911598507@nixpkgs.nixlore.dev>
In-Reply-To: <179732.patch.bf0608a64253@nixpkgs.nixlore.dev>
References: <179732@nixpkgs.nixlore.dev> <179732.patch.bf0608a64253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179732#discussion_r911598507
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -55,6 +55,12 @@ in mkLicense lset) ({
>      fullName = "GNU Affero General Public License v3.0 or later";
>    };
>  
> +  aladdin = {

Put this modification in a separate commit.
