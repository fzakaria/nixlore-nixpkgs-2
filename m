From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_netcoredbg_2.0.0-895_=E2=86=92_2.2.0-961?=
Date: Wed, 22 Feb 2023 17:39:01 +0000
Message-ID: <217720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217720
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: netcoredbg
- Latest released version: 2.2.0-961

- Current version on the unstable channel: 2.0.0-895
- Current version on the stable/release channel: 2.0.0-895

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**
@leo60228

For me this update is particularly important as I think the current version that is available in the nixpkgs does not work correctly with dotnet 7. I downloaded netcoredbg manually from their github repo and can run it with no problems on a dotnet 7 project.

Usually I'd just create a PR but this is beyond me currently as I have little idea what happens with the current patches, managed vs unmanaged, and passthrough dependencies :(

-----

Note for maintainers: Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217720
