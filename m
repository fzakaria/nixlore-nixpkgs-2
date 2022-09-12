From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meerk40t: init at 0.8.0031
Date: Mon, 12 Sep 2022 14:04:29 +0000
Message-ID: <190587.c1243792518@nixpkgs.nixlore.dev>
In-Reply-To: <190587@nixpkgs.nixlore.dev>
References: <190587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190587#issuecomment-1243792518
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the file opener crash. It needed some glue for running GTK apps.
