From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lv_img_conv: init at 0.4.0
Date: Wed, 18 Jan 2023 08:34:24 +0000
Message-ID: <204924.c1386673129@nixpkgs.nixlore.dev>
In-Reply-To: <204924@nixpkgs.nixlore.dev>
References: <204924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204924#issuecomment-1386673129
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt 
> Can you add `passthru.updateScript = nix-update-script { };`?

Sure, I added the parameter. I looked at some other packets for the specific syntax, or do you specifically want the braces to be empty?

What does the update script do?
