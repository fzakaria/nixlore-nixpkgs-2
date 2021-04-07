From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] yubikey-manager: 3.1.2 -> 4.0.1
Date: Wed, 07 Apr 2021 18:59:08 +0000
Message-ID: <118725.c815150377@nixpkgs.nixlore.dev>
In-Reply-To: <118725@nixpkgs.nixlore.dev>
References: <118725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118725#issuecomment-815150377
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please drop commits 1f0519d583a5d8205e40ba2802b4b481d496d7eb and 10c62d83accce3e544d6a473409c52de207e6aa2 (via `git rebase -i master`) - no need to include a commit and its revert into the PR.
