From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dconf-editor: Respect NIX_GSETTINGS_OVERRIDES_DIR variable
Date: Tue, 29 Mar 2022 09:13:26 +0000
Message-ID: <166211.c1081626229@nixpkgs.nixlore.dev>
In-Reply-To: <166211@nixpkgs.nixlore.dev>
References: <166211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166211#issuecomment-1081626229
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### dconf-editor from master
![image](https://user-images.githubusercontent.com/705123/160576968-f80e6528-1f62-4a1a-be47-e5b17dc9e019.png)

### dconf-editor from this branch
![image](https://user-images.githubusercontent.com/705123/160577097-ad3b624e-c74f-4bd2-a8bc-6aa4a2304d1c.png)

This one correctly uses the background I [set in my config](https://github.com/jtojnar/nixfiles/blob/e958fa8650cfd3090679e47adca85581b3f4ee3c/hosts/theo/configuration.nix#L359).
