From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindfs: 1.14.8 -> 1.14.9
Date: Mon, 25 Jan 2021 01:12:38 +0000
Message-ID: <110727.c766479851@nixpkgs.nixlore.dev>
In-Reply-To: <110727@nixpkgs.nixlore.dev>
References: <110727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110727#issuecomment-766479851
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog
```
2021-01-24  Martin Pärtel <martin dot partel at gmail dot com>

	* Non-zero exit code when unable to chdir into source dir (issue #93).
	* Pass through "-o fsname" to FUSE (issue #94).
	* Released 1.14.9
```
