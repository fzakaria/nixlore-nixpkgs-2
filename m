From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.346.3 -> 2.361.1
Date: Thu, 08 Sep 2022 10:44:10 +0000
Message-ID: <190298.c1240544497@nixpkgs.nixlore.dev>
In-Reply-To: <190298@nixpkgs.nixlore.dev>
References: <190298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190298#issuecomment-1240544497
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading through https://www.jenkins.io/doc/upgrade-guide/2.361/ we might want to change the module to using a newer jdk (currently uses jdk11). Although that can be done in a separate PR.
