Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864457;
	b=3vE7IZ5D+YPmx8ulyH0T0sHp925eEsHXSVm7J61qG1B0I1GVWXVLW4tdhiN/zdomTrGq
	 PtTkQR2bMtsC4AVpQBzwM9P6FqlTVC5ZAEtvQW636pWcroVrkdSjFV2T3QfRPYDaCSpoO
	 kGMvGDCTdeLZ9eit9d9qLpZP/jnouuQiZUR5L/u+U/rEyIDQp9yLLO0/4mUfMm/evAvVh
	 LECYrg8RmiKKItf7n4nE+juFu0w3/L1TZl5wfT5HWbgsGKb3p6o/sS/OuIO97SYaKRFyc
	 GyE4KqaN4o7dYJmU4lQRwa/J9o81O3jb36/N3mwBmE5t5qs5UpPm9u+AXGVyBwWyJbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864457;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UsgZw5yiFcQmOO+WIP6QwrBHO6Ip17tr3Ytkdn6l6/g=;
	b=449wPjILCphYROX/xzgMyO4MttQeAjiJkmthXjdFmRhjuVNT3ZVJ+/M1Txb9tucEFWms
	 H4gYpQS9Kne77rKCf4oLRd6Aaf4FI1LaDJfTDR2aC7j+8I43m3agjuWMqMxU5/lmaSvaY
	 zqMObMpf/sn8CnxORUwrI31/eWK9Uvd71HmPw/NR8cJu69R2Gzc8hJNyOZmYd6FcOzU1Y
	 XXoc3rQrHz5XJEZUrJw8damX39/GD+lKJpKQ31hPbYg7bqyrWeRH6N80ShK6WjEZwyz/g
	 radvJmid0240CWVnkzqRaQ+Bt2wS3y0SDYk7HQShzUs71KkPNOBlMH4gCKR6bCFgrog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRgbgDjb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68FEF606A338
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 14:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRgbgDjb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB42A1F000D9;
	Mon, 21 Dec 2026 14:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864457;
	bh=UsgZw5yiFcQmOO+WIP6QwrBHO6Ip17tr3Ytkdn6l6/g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jRgbgDjbixcghfwOpQjgsE5VhkZFNfHP5cRF6fs0KxtmrwLLfUf9L7RkudG9iqtlG
	 RUH4oXfCpCuuHZsWm2D8vzKfnVw+JXX+iFFpUWpR9CuompVmmDg3uogzSKorO3FCgD
	 tyzs6bf0XB6VXXy0sW9g9RvAKmQbk8ga9uxfxOiL6XKcW3D4q/ayKiCx8dw1aaixBX
	 YMQEWiRyWWeHOqvhrNndgisHziq1DADi9Gc/tZzOLTp32lx2Ovcs0zyfV7NHsJMk5p
	 QmHcFKxg9U/D56GwAmvbOP0lln34xxyCq47/p9W5Wy/4aGEAHDD7gThZNTO5ZQ8Jm6
	 wXgjB6C8AVFTQ==
Message-ID: <sashiko-outbox-281828@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/15] vfio: selftests: Enable builds on 64-bit PowerPC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Narayana Murty N" <nnmlinux@linux.ibm.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221143109.90438-3-nnmlinux@linux.ibm.com>
References: <20261221143109.90438-1-nnmlinux@linux.ibm.com>
 <20261221143109.90438-3-nnmlinux@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 14:47:36 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] vfio: selftests: native LLVM builds fail on ppc64 and ppc64le
- [Medium] vfio: selftests: VFIO_PPC_PROBE fails under Clang with
  -Werror flags
- [Medium] vfio: selftests: missing PCI config endianness conversion on
  big-endian ppc64
- [Low] vfio: selftests: unconditional VFIO_PPC_PROBE breaks PowerPC
  clean target
- [Low] vfio: selftests: duplicate lib.mk toolchain selection before
  include
- [Low] vfio: selftests: VFIO_PPC_CC overrides command-line CLANG_FLAGS
  target
--

commit 043ae473d635a7ea0be723cddb3aeb846bcb320f
Author: Narayana Murty N <nnmlinux@linux.ibm.com>

vfio: selftests: Enable builds on 64-bit PowerPC

This patch enables building the VFIO selftests on 64-bit PowerPC by
probing the effective GCC or Clang compiler for __powerpc64__ before
deciding whether the target architecture is supported.

> diff --git a/tools/testing/selftests/vfio/Makefile b/tools/testing/selfte=
sts/vfio/Makefile
> index 2c32c48db5098..0dbaed5eaa91b 100644
> --- a/tools/testing/selftests/vfio/Makefile
> +++ b/tools/testing/selftests/vfio/Makefile
> @@ -1,6 +1,45 @@
>  ARCH ?=3D $(shell uname -m)
> =20
> -ifeq (,$(filter $(ARCH),aarch64 arm64 x86 x86_64))
> +VFIO_ARCH_SUPPORTED :=3D $(filter $(ARCH),aarch64 arm64 x86 x86_64)

[ ... ]

> +ifneq (,$(filter $(ARCH),powerpc ppc64 ppc64le))

[Severity: Medium]
Can the VFIO PCI selftests work on big-endian ppc64 without endianness
conversion in libvfio?

The kernel VFIO PCI config space ABI transfers little-endian values, while
vfio_pci_config_read() and vfio_pci_config_write() in
tools/testing/selftests/vfio/lib/include/libvfio/vfio_pci_device.h pass
host-endian u16 and u32 buffers directly to pread() and pwrite().

On big-endian ppc64, vfio_pci_config_readw() and readl() return
byte-swapped PCI IDs and command bits, and vfio_pci_config_writew() writes
byte-swapped bits to the PCI command register (for example, setting
PCI_COMMAND_MASTER writes 0x0400 instead of 0x0004).  Should those helpers
convert to and from little-endian, or should PowerPC builds be restricted
to little-endian 64-bit targets?

> +ifneq (,$(filter command% %override,$(origin CC)))
> +VFIO_PPC_CC :=3D $(CC)
> +else ifneq ($(LLVM),)
> +ifeq ($(CROSS_COMPILE)$(filter powerpc,$(ARCH)),)
> +$(error Specify CROSS_COMPILE or ARCH=3Dpowerpc to select the clang targ=
et)
> +endif

[Severity: Medium]
Does this break native LLVM=3D1 builds on ppc64le and ppc64 hosts?

Running "make -C tools/testing/selftests TARGETS=3Dvfio LLVM=3D1" enters th=
is
Makefile with ARCH unset because tools/testing/selftests/Makefile does not
export ARCH, so "ARCH ?=3D $(shell uname -m)" sets ARCH to ppc64le or ppc64
and triggers this error.

Setting ARCH to raw uname -m before including lib.mk also prevents lib.mk
from auto-detecting the native triple via "$(CLANG) -print-target-triple"
when ARCH is empty, and lib.mk has no CLANG_TARGET_FLAGS_ppc64le or
CLANG_TARGET_FLAGS_ppc64 entry.  Passing ARCH=3Dpowerpc LLVM=3D1 on a native
big-endian ppc64 host as the error suggests also forces
--target=3Dpowerpc64le-linux-gnu instead of the big-endian host target.

> +VFIO_PPC_CC :=3D $(if $(filter %/,$(LLVM)),$(LLVM))clang$(if $(filter -%=
,$(LLVM)),$(LLVM)) \
> +	       $(CLANG_FLAGS) \
> +	       $(if $(CROSS_COMPILE),--target=3D$(notdir $(CROSS_COMPILE:%-=3D%=
)),--target=3Dpowerpc64le-linux-gnu)

[Severity: Low]
Can VFIO_PPC_CC override a --target=3D passed via command-line CLANG_FLAGS?

In tools/testing/selftests/lib.mk, "CLANG_FLAGS +=3D --target=3D..." is a
non-override assignment that GNU Make ignores when CLANG_FLAGS comes from
the command line or "make -e".  Because VFIO_PPC_CC unconditionally
appends --target=3Dpowerpc64le-linux-gnu after $(CLANG_FLAGS), invoking
"make ARCH=3Dpowerpc LLVM=3D1 CLANG_FLAGS=3D--target=3Dpowerpc-linux-gnu" p=
robes
as 64-bit and then compiles as 32-bit in lib.mk instead of skipping the
unsupported target.

> +else
> +VFIO_PPC_CC :=3D $(CROSS_COMPILE)gcc
> +endif
> +ifneq (,$(filter command% %override,$(origin CFLAGS)))
> +VFIO_PPC_CFLAGS :=3D $(CFLAGS)
> +else
> +VFIO_PPC_CFLAGS :=3D $(USERCFLAGS) $(EXTRA_CFLAGS)
> +endif

[Severity: Low]
Is it necessary to duplicate lib.mk's CC, LLVM, CROSS_COMPILE, and CFLAGS
selection logic here?

Mirroring lib.mk before including it already diverges in details such as
-fintegrated-as and CLANG_FLAGS origin handling, and will drift as lib.mk
evolves.  Following tools/testing/selftests/x86/Makefile, this Makefile
could include ../lib.mk first (with OVERRIDE_TARGETS =3D 1) and probe $(CC)
directly before populating TEST_GEN_PROGS and all prerequisites.

> +VFIO_PPC_PROBE :=3D $(shell echo __powerpc64__ | $(VFIO_PPC_CC) $(VFIO_P=
PC_CFLAGS) $(CPPFLAGS) $(TARGET_ARCH) -x c -E -P - 2>/dev/null && echo ok)
> +# A compiler that cannot be run is an error, not a 32-bit target.
> +ifeq (,$(filter ok,$(VFIO_PPC_PROBE)))
> +$(error Cannot run '$(VFIO_PPC_CC)' to detect the PowerPC word size)
> +endif

[Severity: Medium]
Does VFIO_PPC_PROBE fail on top-level "make ARCH=3Dpowerpc LLVM=3D1
kselftest-all" builds?

scripts/Makefile.clang exports CLANG_FLAGS containing -fintegrated-as (or
-fno-integrated-as) together with -Werror=3Dunused-command-line-argument.
Because this probe invokes Clang with -E only, Clang treats
-fintegrated-as as an unused argument, exits non-zero, and aborts make
with the "Cannot run" error.

Passing -Wno-unused-command-line-argument (or -Wno-error) to the -E probe
would avoid this failure.

> +ifneq (,$(filter 1,$(VFIO_PPC_PROBE)))
> +VFIO_ARCH_SUPPORTED :=3D $(ARCH)
> +endif
> +endif
> +
> +ifeq (,$(VFIO_ARCH_SUPPORTED))
>  # Do nothing on unsupported architectures
>  include ../lib.mk
>  else

[Severity: Low]
Does running VFIO_PPC_PROBE unconditionally at parse time break the clean
target on PowerPC?

After cross-building on a non-PowerPC host, running
"make ARCH=3Dpowerpc kselftest-clean" without repeating CROSS_COMPILE probes
host gcc, leaves VFIO_ARCH_SUPPORTED empty, and takes the unsupported
branch that skips TEST_GEN_PROGS, EXTRA_CLEAN, and lib/libvfio.mk, so
clean deletes nothing.  Conversely, cleaning when the configured
cross-compiler is unavailable aborts make at parse time via $(error ...).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221143109.9043=
8-1-nnmlinux@linux.ibm.com?part=3D2
