From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taoup: init at 1.1.14
Date: Thu, 16 Sep 2021 20:21:41 +0000
Message-ID: <136751.rc710447412@nixpkgs.nixlore.dev>
In-Reply-To: <136751@nixpkgs.nixlore.dev>
References: <136751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136751#discussion_r710447412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/taoup/Gemfile b/pkgs/tools/misc/taoup/Gemfile
> @@ -0,0 +1,3 @@
> +source 'https://rubygems.org'
> +
> +gem 'ansi'

Please add this to rubyPackages instead.
