From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-08-06
Date: Sat, 06 Aug 2022 18:44:32 +0000
Message-ID: <185426.c1207262740@nixpkgs.nixlore.dev>
In-Reply-To: <185426@nixpkgs.nixlore.dev>
References: <185426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185426#issuecomment-1207262740
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Highlight reel:

| commit      | description |
| ----------- | ----------- |
| c22150c09ef | python310Packages.jsonschema: 4.7.2 -> 4.9.1 |
| b55345f1314 | cairo: pull upstream fix for grayscale aliasing bug |
| 6f8fdc5b87b | SDL: add patch for CVE-2022-34568 |
| 19c5c57e72d | libtiff: add patch for CVE-2022-34526 |
| 67dece3b2c0 | python310Packages.attrs: 21.4.0 -> 22.1.0 |
| b34a4df8574 | [staging] cmake: 3.23.3 -> 3.24.0 |
| 83daa6a3161 | nspr: 4.34 -> 4.34.1 |
| c817efe660f | gcc: extend stripping of .a libraries and .o objects |
| b4ba441d7c8 | python310: 3.10.5 -> 3.10.6 |
| 112cd59c6ab | vim: 9.0.0115 -> 9.0.0135 |
| ae26091d373 | python3Packages.django_3: 3.2.14 -> 3.2.15 |
| 3d17b4c305c | cmake/setup.sh: allow for cmakeBuildDir to be configured |
| 09c61607460 | libcap: 2.63 -> 2.65 |
| 5e2471dfecf | perldevel: 5.35.9 -> 5.37.0, perl-cross: 31dac3e2 -> c8760457 |
| 20868cb2d07 | perl: 5.34.1 -> 5.36.0 |
| eba5f13c08c | go_1_18: 1.18.4 -> 1.18.5 |
| 81163361cc3 | openh264: 2.2.0 -> 2.3.0 |
| 8907016b22e | linuxHeaders: 5.18 -> 5.19 |
| f2298fcf8f5 | unbound: 1.16.0 -> 1.16.2 |
| c78ef1c764f | libdvdread: 6.1.2 -> 6.1.3 (#184291) |
| d1cc42ef524 | libnl: 3.5.0 -> 3.7.0 |
| 964ee6f55f2 | libwebp: 1.2.2 -> 1.2.3 |
| 549e08c8e8a | bintools-wrapper, cc-wrapper: avoid invalid export of 'expand-response-params' |
| 5dfbe0ac192 | iwd: 1.28 -> 1.29 |
| a4cfeb7cf18 | cmake: 3.23.2 -> 3.23.3 |
| c826b18a286 | patchelf: 0.14.5 -> 0.15.0 |
| d82ce045579 | windows.mingw_w64: enable stripping |
| 51d1d82cc1c | libass: 0.15.2 -> 0.16.0 |
| 4c1987ddb18 | python310Packages.urllib3: 1.26.10 -> 1.26.11 |
| d338b732615 | ell: 0.51 -> 0.52 |
| bf817382e73 | gnupg: 2.3.6 -> 2.3.7 |
| 43f0842a919 | freeglut: 3.2.1 -> 3.2.2 |
| e384d91be48 | libfido2: depend on pcsclite to support nfc keys |
| a79c8da189e | libfido2: 1.10.0 -> 1.11.0 |
