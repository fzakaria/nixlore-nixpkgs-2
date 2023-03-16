From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: What to do with the broken harmonia package
Date: Thu, 16 Mar 2023 14:51:26 +0000
Message-ID: <221498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221498
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Harmonia](https://github.com/helsinki-systems/harmonia) (a nix-serve alternative written in rust) in nixpkgs is currently broken. A functional [fork](https://github.com/nix-community/harmonia/) exists.

I had asked the people behind the project already what to do with. Response was like that:

> I don't know 100% how to deal with this. Because actually i want to keep supporting harmonia but i'm really busy right now. i'm sorry we haven't upstreamed harmonia into the nixpkgs either, the package in our repo is still building. just against nix2.11 iirc

So they are still using the project but they do not see maintaining a nixpkgs package as their priority. I didn't wanted to steal their name from them either.

https://github.com/NixOS/nixpkgs/pull/221320

Please thumbs up or down if we should switch to nix-community fork.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221498
