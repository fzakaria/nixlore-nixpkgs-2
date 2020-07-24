From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_flatpak:_1.6.3_=E2=86=92_1.8.1?=
Date: Fri, 24 Jul 2020 16:33:47 +0000
Message-ID: <93771.c663625244@nixpkgs.nixlore.dev>
In-Reply-To: <93771@nixpkgs.nixlore.dev>
References: <93771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93771#issuecomment-663625244
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is weird, there are no errors other than `error: The name org.flatpak.Authenticator.Oci was not provided by any .service files` and D-Feet can see the service:

![image](https://user-images.githubusercontent.com/705123/88413809-1eb68a00-cddc-11ea-9c0f-2ff40e225249.png)

Full log: [test-oci-registry@system.wrap.test.log](https://github.com/NixOS/nixpkgs/files/4973149/test-oci-registry%40system.wrap.test.log)
