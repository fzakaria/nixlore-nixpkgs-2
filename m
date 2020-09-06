From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesurvey: 3.23.0+200813 -> 4.3.13+200824
Date: Sun, 06 Sep 2020 23:06:29 +0000
Message-ID: <97313.c687927729@nixpkgs.nixlore.dev>
In-Reply-To: <97313@nixpkgs.nixlore.dev>
References: <97313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97313#issuecomment-687927729
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker can you do this update? it don't work with this naive attempt.
when mayor rewrites are needed, it is a good opportunity to use nginx instead of httpd (it's commonly used now in nixos modules)

i get this error when opening in browser:
![Screenshot from 2020-09-07 01-01-16](https://user-images.githubusercontent.com/91113/92336959-3c973000-f0a6-11ea-99ca-4fc3becb415c.png)

> LimeSurvey table settings_global not found in database
