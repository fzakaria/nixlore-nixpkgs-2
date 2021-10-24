From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia driver build failure on 5.14.1
Date: Sun, 24 Oct 2021 09:42:46 +0000
Message-ID: <137507.c950293090@nixpkgs.nixlore.dev>
In-Reply-To: <137507@nixpkgs.nixlore.dev>
References: <137507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137507#issuecomment-950293090
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alsvartr Yes, it is fixed for builds of 5.14. And unfortunately there is no guarantee that the nvidia drivers will continue building in the future. My personal solution will be to make sure never to get anything from nvidia again 🙂
