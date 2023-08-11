From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml-protoc-plugin: init at 4.3.1
Date: Fri, 11 Aug 2023 18:53:09 +0000
Message-ID: <248155.r1574226026@nixpkgs.nixlore.dev>
In-Reply-To: <248155@nixpkgs.nixlore.dev>
References: <248155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248155#pullrequestreview-1574226026
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also please add yourself to the list in one commit, and then modify the package in one other. This is to ensure we can revert the commit affecting the package without breaking evaluation even if you add yourself as maintainer to other packages in the meantime.
