From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fcitx5-sayura: init at 5.0.8
Date: Thu, 10 Aug 2023 11:02:59 +0000
Message-ID: <248318.r1571625054@nixpkgs.nixlore.dev>
In-Reply-To: <248318@nixpkgs.nixlore.dev>
References: <248318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248318#pullrequestreview-1571625054
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

By the way, `nix build '.#nixosTests.fcitx5'` builds failed on my machine which is related to qt on the master. And you can add sayura into update.py to make the script work with it.
