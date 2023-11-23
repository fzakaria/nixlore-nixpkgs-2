From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use a serial bluetooth device
Date: Thu, 23 Nov 2023 14:24:54 +0000
Message-ID: <116328.c1824523355@nixpkgs.nixlore.dev>
In-Reply-To: <116328@nixpkgs.nixlore.dev>
References: <116328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116328#issuecomment-1824523355
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @wucke13 :wave: 

If I look through the package then I see that `rfcomm` has been added to the bluez package behind the `--enable-deprecated` flag. Does this mean that this issue has been resolved? If so, would you be able to close this issue?

(I'm going through issues marked as stale to see what can be triaged. If this issue still exists then don't mind me.)
