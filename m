From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: init
Date: Tue, 02 May 2023 23:35:50 +0000
Message-ID: <228422.c1532279942@nixpkgs.nixlore.dev>
In-Reply-To: <228422@nixpkgs.nixlore.dev>
References: <228422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228422#issuecomment-1532279942
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating the labels against the gitea/forgejo instance requires getting a new registration token and dropping the runner config.

Guess we need to account for that.
