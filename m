From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] outline: 0.68.1 -> 0.69.2
Date: Tue, 23 May 2023 11:37:31 +0000
Message-ID: <232235.c1559118724@nixpkgs.nixlore.dev>
In-Reply-To: <232235@nixpkgs.nixlore.dev>
References: <232235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232235#issuecomment-1559118724
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason we're using nodejs 16, which has been marked insecure by #229910. I've pushed another commit that should fix this issue.
