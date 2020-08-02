From: "cohei" <cohei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chruby-fish: init at 0.8.2
Date: Sun, 02 Aug 2020 20:16:07 +0000
Message-ID: <94345.c667719558@nixpkgs.nixlore.dev>
In-Reply-To: <94345@nixpkgs.nixlore.dev>
References: <94345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94345#issuecomment-667719558
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is convenient but not necessary to install chruby-fish. So I attempted to keep dependencies minimum. For example, when someone is using both chruby and chruby-fish for bash and fish respectively, this may avoid trouble.
