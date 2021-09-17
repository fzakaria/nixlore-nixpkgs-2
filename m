From: "dmivankov" <dmivankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman run doesn't work under user account
Date: Fri, 17 Sep 2021 12:41:33 +0000
Message-ID: <138266.c921766005@nixpkgs.nixlore.dev>
In-Reply-To: <138266@nixpkgs.nixlore.dev>
References: <138266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138266#issuecomment-921766005
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be related to created user account via root commands rather than `configuration.nix`, will try to migrate and see if it helps
