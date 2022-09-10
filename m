From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fusuma: 1.3.0 -> 2.4.1
Date: Sat, 10 Sep 2022 17:55:17 +0000
Message-ID: <190696.rc967684107@nixpkgs.nixlore.dev>
In-Reply-To: <190696.patch.73f6b8945f22@nixpkgs.nixlore.dev>
References: <190696@nixpkgs.nixlore.dev> <190696.patch.73f6b8945f22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190696#discussion_r967684107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fusuma/Gemfile b/pkgs/tools/inputmethods/fusuma/Gemfile
> @@ -1,2 +1,2 @@
>  source 'https://rubygems.org'
> -gem "fusuma"
> +gem 'fusuma', '2.4.1'

Is that working with the updater?
