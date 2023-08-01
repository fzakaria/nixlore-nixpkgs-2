From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Tue, 01 Aug 2023 19:52:31 +0000
Message-ID: <245509.c1660984241@nixpkgs.nixlore.dev>
In-Reply-To: <245509@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#issuecomment-1660984241
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My plan was to start defaulting to python3.11 in the coming week.

Instantiating home-assistant results in an infinite recursion right now btw.
