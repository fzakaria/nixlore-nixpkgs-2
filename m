From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishplugins: forgit fix dependency linking
Date: Wed, 28 Apr 2021 22:59:51 +0000
Message-ID: <120962.c828834630@nixpkgs.nixlore.dev>
In-Reply-To: <120962@nixpkgs.nixlore.dev>
References: <120962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120962#issuecomment-828834630
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@legendofmiracles you probably have fzf in your path. If you try to remove it, it should not work with the old version. (removing git should produce the same)
