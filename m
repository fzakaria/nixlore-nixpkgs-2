From: "asininemonkey" <asininemonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker bypasses NixOS firewall exposing ports on the external interface
Date: Wed, 16 Nov 2022 00:23:59 +0000
Message-ID: <111852.c1316075402@nixpkgs.nixlore.dev>
In-Reply-To: <111852@nixpkgs.nixlore.dev>
References: <111852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111852#issuecomment-1316075402
X-GitHub-Login: asininemonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potential solution here. Perhaps a toggle to add said rules is required: https://github.com/chaifeng/ufw-docker
