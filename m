From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postrunner: init at 1.0.5
Date: Fri, 19 Feb 2021 12:30:43 +0000
Message-ID: <113317.rc579150704@nixpkgs.nixlore.dev>
In-Reply-To: <113317.patch.484cf053176d@nixpkgs.nixlore.dev>
References: <113317@nixpkgs.nixlore.dev> <113317.patch.484cf053176d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113317#discussion_r579150704
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/postrunner/Gemfile b/pkgs/applications/misc/postrunner/Gemfile
> @@ -0,0 +1,2 @@
> +source 'https://rubygems.org'
> +gem 'postrunner'

Can we pin the version here?
