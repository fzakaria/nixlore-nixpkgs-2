From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.ICU: update to 66108 and restruct
Date: Fri, 29 Jan 2021 08:52:47 +0000
Message-ID: <111129.c769669609@nixpkgs.nixlore.dev>
In-Reply-To: <111129@nixpkgs.nixlore.dev>
References: <111129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111129#issuecomment-769669609
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree on simplifying bootstrapping. Libtapi in particular is rebuilt 3 times and is a very long build.
