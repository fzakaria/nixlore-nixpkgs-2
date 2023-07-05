From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cherrypy: set CI environment variable
Date: Wed, 05 Jul 2023 10:11:36 +0000
Message-ID: <240856.c1621455635@nixpkgs.nixlore.dev>
In-Reply-To: <240856@nixpkgs.nixlore.dev>
References: <240856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240856#issuecomment-1621455635
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python310Packages.cherrypy python310Packages.cherrypy.passthru.tests
