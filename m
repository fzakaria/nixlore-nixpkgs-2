From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apache-kafka connected to local zookeeper often fails to start up
Date: Fri, 01 Apr 2022 13:38:49 +0000
Message-ID: <127226.c1085914763@nixpkgs.nixlore.dev>
In-Reply-To: <127226@nixpkgs.nixlore.dev>
References: <127226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127226#issuecomment-1085914763
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fwiw, kafka is moving away from zookeeper, maintaining its own metadata using its own means instead.
