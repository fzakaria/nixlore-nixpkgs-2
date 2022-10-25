From: "stnert" <stnert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bugfix -> deltachat-desktop
Date: Tue, 25 Oct 2022 21:37:59 +0000
Message-ID: <197796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197796
X-GitHub-Login: stnert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the tests made with the binary, the problem is in the libdeltachat version, I have up the default.nix for more information. 

Thanks to support -> @hugosenari

Print of build -> ![Screenshot from 2022-10-25 17-36-12](https://user-images.githubusercontent.com/48295298/197886399-2f32f894-0a37-4779-809b-3a03642e8462.png)

Default.nix with the corrections  -> https://github.com/stnert/My-Configuration-NixOS/blob/main/default.nix

###### Notify maintainers
@thiagokokada @Misterio77 

maintainer:
 
@dotlambda

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197796
