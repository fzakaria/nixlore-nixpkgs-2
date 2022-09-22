From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluemail: init at 1.131.4-1795
Date: Thu, 22 Sep 2022 09:29:55 +0000
Message-ID: <154284.r1116706413@nixpkgs.nixlore.dev>
In-Reply-To: <154284@nixpkgs.nixlore.dev>
References: <154284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154284#pullrequestreview-1116706413
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact that upgrading or downgrading (query all snapshots for the correct version) needs to be done by hand is not optimal, but I don't think it's a requirement for nixpkgs to provide those functions. If it is, maybe I could help with that by writing a script.
