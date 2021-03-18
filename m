From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldb: Switch from llvmPackages_latest to llvmPackages
Date: Thu, 18 Mar 2021 11:19:08 +0000
Message-ID: <116736.c801839354@nixpkgs.nixlore.dev>
In-Reply-To: <116736@nixpkgs.nixlore.dev>
References: <116736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116736#issuecomment-801839354
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this was intentional: f396492e6e16b20802d964c514f3c2f5b72c6744 (#99365).
@Mic92 the current approach seems very inconsistent to me do we really want it to default to the latest version?
