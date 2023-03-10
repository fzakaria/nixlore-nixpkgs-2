From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libxcrypt: Build only with strong hashes
Date: Fri, 10 Mar 2023 22:15:02 +0000
Message-ID: <220557.c1464543683@nixpkgs.nixlore.dev>
In-Reply-To: <220557@nixpkgs.nixlore.dev>
References: <220557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220557#issuecomment-1464543683
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not validate the used scheme value so far, and I don't have the energy to make it do that.
