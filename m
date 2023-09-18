From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Seems impossible to configure kanata with universal keyboard settings, via current implementation of `services.kanata`
Date: Mon, 18 Sep 2023 05:49:53 +0000
Message-ID: <255809.c1722789834@nixpkgs.nixlore.dev>
In-Reply-To: <255809@nixpkgs.nixlore.dev>
References: <255809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255809#issuecomment-1722789834
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does setting `services.kanata.keyboards.default.devices = [ ]` work for you?
