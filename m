From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-prezto: install to right place
Date: Tue, 09 Feb 2021 01:18:15 +0000
Message-ID: <111264.c775580368@nixpkgs.nixlore.dev>
In-Reply-To: <111264@nixpkgs.nixlore.dev>
References: <111264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111264#issuecomment-775580368
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build phase is completely needed, otherwise you can't source anything at all.

Was this tested at all before merging?
