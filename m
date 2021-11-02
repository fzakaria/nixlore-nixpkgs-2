From: "yqmmm" <yqmmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong /etc/fstab order due to toposort in fileSystems
Date: Tue, 02 Nov 2021 08:38:46 +0000
Message-ID: <144198.c957223081@nixpkgs.nixlore.dev>
In-Reply-To: <144198@nixpkgs.nixlore.dev>
References: <144198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144198#issuecomment-957223081
X-GitHub-Login: yqmmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. So `fileSystems.<name>.depends` is on `unstable`.
I'm gonna close this issue. Leaned a lot though
