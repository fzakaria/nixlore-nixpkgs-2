From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tnat64: init at 0.05
Date: Tue, 11 May 2021 13:34:49 +0000
Message-ID: <121714.c838486624@nixpkgs.nixlore.dev>
In-Reply-To: <121714@nixpkgs.nixlore.dev>
References: <121714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121714#issuecomment-838486624
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you. It looks like `dlsym` is not working as expected on darwin, I'll mark it as a bad platform.
