From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gsconnect: fix installed tests
Date: Sat, 28 Nov 2020 18:47:40 +0000
Message-ID: <105272.c735275486@nixpkgs.nixlore.dev>
In-Reply-To: <105272@nixpkgs.nixlore.dev>
References: <105272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105272#issuecomment-735275486
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why should it not use `wrapGApp "$installedTests/libexec/installed-tests/gsconnect/minijasmine"`?
