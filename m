From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switching users doesn't work since staging merge
Date: Sun, 03 Jan 2021 12:58:57 +0000
Message-ID: <108313.c753613363@nixpkgs.nixlore.dev>
In-Reply-To: <108313@nixpkgs.nixlore.dev>
References: <108313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108313#issuecomment-753613363
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pam was upgraded https://github.com/NixOS/nixpkgs/pull/107185. Could you rebuild and test without that commit?
