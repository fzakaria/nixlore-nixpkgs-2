From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newman: init at 5.2.0
Date: Fri, 11 Sep 2020 10:06:03 +0000
Message-ID: <92986.rc486945621@nixpkgs.nixlore.dev>
In-Reply-To: <92986.rc486942998@nixpkgs.nixlore.dev>
References: <92986@nixpkgs.nixlore.dev> <92986.rc486942998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92986#discussion_r486945621
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/newman/package.json b/pkgs/development/web/newman/package.json
> @@ -0,0 +1,3 @@
> +[
> +  { "newman": "git+https://github.com/postmanlabs/newman.git#v5.1.2" }

I followed the spacegun package example in fact I'm ok to simplify it
