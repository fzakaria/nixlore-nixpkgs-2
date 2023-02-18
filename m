From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librtlsdr: remove
Date: Sat, 18 Feb 2023 18:02:16 +0000
Message-ID: <216931.r1304621893@nixpkgs.nixlore.dev>
In-Reply-To: <216931@nixpkgs.nixlore.dev>
References: <216931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216931#pullrequestreview-1304621893
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please write in the commit message about this only removing a duplicate package? I wast at first afraid the package was dead upstream.

Are the Nix exprs similar enough that we can use a backward compat alias instead of a throw?
