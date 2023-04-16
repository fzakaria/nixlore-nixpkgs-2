From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydruid: init at 0.6.5
Date: Sun, 16 Apr 2023 13:58:50 +0000
Message-ID: <226256.c1510388717@nixpkgs.nixlore.dev>
In-Reply-To: <226256@nixpkgs.nixlore.dev>
References: <226256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226256#issuecomment-1510388717
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose I can patch out the console script, and leave off the CLI dependencies, so that we don't produce a broken install.
