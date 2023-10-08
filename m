From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jupyter-server: disable failing test_copy_big_dir on all linux
Date: Sun, 08 Oct 2023 10:48:53 +0000
Message-ID: <259428.c1751995897@nixpkgs.nixlore.dev>
In-Reply-To: <259428@nixpkgs.nixlore.dev>
References: <259428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259428#issuecomment-1751995897
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't you think that this error is due to the lack of network access within the test environment ?
