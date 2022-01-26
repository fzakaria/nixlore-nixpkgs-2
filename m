From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Level up the test functions
Date: Wed, 26 Jan 2022 00:00:40 +0000
Message-ID: <156785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156785
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

 - [ ] move generic testing functions into a separate file. (which may import other files of course)
 - [ ] document them in the Nixpkgs manual

Some functions, off the top of my head:

 - [x] testVersion
 - [x] testEqualDerivation
 - [x] invalidateFetcherByDrvHash
 - [ ] #156613 
 - [ ] nixosTest
 - [ ] nixosTests

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156785
