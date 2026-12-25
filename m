Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160339;
	b=Iz31DzV5eHDxjwEKDapDMHiNfmuOy/cjXLr5dYV6/T6hkr8SHNji76UPvMS9OoYFw8ew
	 p7Qprmzf2HxL9b5G6BOwc//Mef4lHN+l7DBa+HZWXaFcFwhvIQtl+i7zybOZ0MzDXU48r
	 kDwK/junAwSHvHCfV6Xqu+WzkerTRsgVcgmgzbW7AhaOYFwpwslmpxdE1dD5AwDBbEuaX
	 t4ZGYedTx8HdV1CK23+3L5aU0TXLt8GAFy0TgMoQulU66SpjFMuM5XOP74SMoZ4YJRiTf
	 6QBncTdpbV0cLtupkEKtQ6/XPyQVYl7p4herN50YgGPkFh9Qv1JBIzIyWprxZ8knldw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0DucJQN7mWwB9Gu0TopWKmQHvcW6eHcK8aUEldYH1+A=;
	b=BdZOD4pVy1DFxUT2lE+zPhq3CbpO3CTWzoxrwA7bW7x5+K/49eDLe+flazekVM465SFG
	 C1aNqyMQfpLQfwzhIurq0guM911gLrNTUUB7Ah/w4aa54B+s+SGnmjgmw983W1MnrT3te
	 kUMXwSzpmOfzWeFISYuMvU68+kYS/sDOZN07AN6bnesHRro55nMTIR4c1tCj+iqCpM68C
	 PaAGtek8tqJcWzoyyivCpn/09PwGk4+EGgTpIuGCOMhkpmaz2oAtiZrkrvxvAs3rQXqp1
	 ct6Amqy8x3q/fyeHI8OGdVe9AbZ0zB2RuTm/S9W/jZG2DARsgEkph9A6kOkk8WSVNaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j2ZbOTS2;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2189606A321
	for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 00:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2189606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j2ZbOTS2
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so22989735e9.0
        for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 16:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160337; x=1798765137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0DucJQN7mWwB9Gu0TopWKmQHvcW6eHcK8aUEldYH1+A=;
        b=j2ZbOTS2gEp2EAoZVqPtSVvORzwgX20QIQpQmgxkyn/czrK0OwJDGKHh83EA9ha8yW
         bnTUncdydSngR++9kVduV3DoEodsgVuEgfna4YySQKC7RwMbS5pVtVzA4vo7U+ad3VRp
         mnz28pO1leOysRq6AVOXW0rZu3OCvQ9fC4CO5hxEUUi4jGYjzY2n+IQeKsG/6KipB+88
         GszYxiFlN7HdCBUlNzuXXrGHKwqBEPrF8CgXpSlJUZxUPk7XtMvdrBquQwLE9gIKKjG8
         hxe4Z3HL3JkfOVLKhCYzTXedxgAfbczNnLmtSFC2JZ/u9eI91fBafjP8uoDUUBhxVFbZ
         2QXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160337; x=1798765137;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0DucJQN7mWwB9Gu0TopWKmQHvcW6eHcK8aUEldYH1+A=;
        b=MnJgco4SxDDPP0I7bYmbzJ0Ol7zZZGz/x5T4fDaJYd50JDZULKYbocOlukdTxAtd+k
         0gYFk+Vnu4oJYLEKoluBGR0eBMC15CqS/mPvLyyp8Fr4w1iCT0shTd0O+xFo48egB3or
         raInAlEYRhih5frWjNu5v2l8wxxxyr7hQuIyRdInSVHAyu18bfYlzDcTewcUjYdwmV2J
         EKlt6Z9Yau6XwHYC6kgpNnovBFx5e94OsLS2z+Kec8QAPSeiWzueBmOQPhvBjs3KblRD
         uPAEJ39QB6mQcbvnJyFPhQkiJ8Oi894AVeE1qcFb8wxgOov8bcKNMcHUWf6A702vKxfL
         t6xw==
X-Forwarded-Encrypted: i=1; AL+hErEAoVdL9a/zjeEByYFX3fEuSZVBGuiQdcS2wjE385bK0fi7atTU0ZQd0ZOw4H3XCYV+wmg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6kKpL+kD3Y/vereb4rHr7KrMJ2afnNZWgzso2imOxwg0Y3GFU
	fbEv6p/A1ZxcJ0742jCCuXiWBrqT8bvrIBx4wJukQcKLvXocFKhiGAS+
X-Gm-Gg: AZFdTZf78eKiJG+QqEh9cITG85npz+EE1ZMRoeCx7aMOr2XSk8UlqV45K4VNA4Z+l2n
	GCfZM1i08x6lE/OnyiP7fBq6WUub3KHifX/9HEgcEQ0lIcY27moipukJzGI/V7MTA89/3XxFHk/
	bQC1cf/3/AQpgWGZeQM3YwmvNYNE7V5bAwJiPa5Xkp8rg6eqrd7+je0ZheEdbjgbgQayPdMVzD+
	VCPJgx4aLJqpMNOHIas6FA9OnyJojnTB6pBwo9RuBrNKMpzAh6TPdIn/0qxbWKwe6fd2pov77KF
	KY+4+phvX3B8d+GWa/PtSjGpTI29OTp74qpDbKM/QnVYc//lqz+NpY/CChV5btQmiuq3bQpoLgt
	P01q0/j3bkT4XqjiCgY4VytE5vDiJ9wyC/5bXQ8zC+L/5YXJhYlXouiFk9MivRvpxVRc1UjqfXQ
	KFcle7kEkLUci0BlTXLsg+aJgcSyQzN17hQ37ACGZ2CvYxtP4XE1BFRNvW7KOdq5ERKVECtoJIb
	2cpTNucNXYXafBqWkLDfCZbD/ha73EYP67yqIwVx7VHJq59cY/NVmJ98Luxh7MI9sYB/Yy9yJqq
	lOxFe+0OPk8pDNU2w2TaSWzYI/JoqBHOOywSdGQ/b3tjcjjPJrxAt+2GijRfAm//kLJ4hGeGCE/
	YeOpks16s2mxpD1sNstkp6cl/TQ1o2ntUgtDC0yVJD8JX5QoHrg5LwqHRJgx6Lufi521U2QRD2y
	9ag8pAq7IQ6QhAnYNH/ZwZbd45VRIWyP8xL7K1ZEm0iH26QUnUhNPyUg+mLfXEm/t/Qoyb30p04
	6Q=
X-Received: by 2002:a05:600c:620b:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bdcf8bfb23mr188946825e9.13.1798160336573;
        Thu, 24 Dec 2026 16:58:56 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm511480135e9.3.2026.12.24.16.58.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 16:58:56 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Anatolij Gustschin <agust@denx.de>,
	David Howells <dhowells@redhat.com>,
	Scott Wood <oss@buserror.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Breno Leitao <leitao@debian.org>,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	linux-crypto@vger.kernel.org
Subject: [PATCH v2 0/4] powerpc/85xx: Fix building and running e500 kernels with Clang
Date: Fri, 25 Dec 2026 01:58:50 +0100
Message-ID: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Building a kernel for e500v1 or e500v2 with Clang fails because Clang
does not recognize -mcpu=8540 and its integrated assembler does not
accept cmpi, cmpli and cmp with three arguments. The first two patches
fix these build failures.

The third patch fixes an early boot crash caused by an lwsync
instruction, which these cores do not have. QEMU executes it anyway, so
the crash only shows up on real hardware. The last patch fixes loading
modules linked with LLD, which marks the .plt section as both writable
and executable.

I tested all four patches on a Turris 1.1 (P2020) running OpenWrt with
Linux 6.18.68, built with Clang 23.1.8 and LLD. The kernel boots, loads
modules, and both networking and the SD card work.

I also tested the series on top of powerpc/next, using
mpc85xx_smp_defconfig with debug info disabled and a few test modules
enabled. Kernels built with Clang and GNU ld, and with GCC 16.2 and GNU
ld, both boot and load modules in QEMU (mpc8544ds, e500v2).

LLD still fails to link vmlinux with this configuration.
CONFIG_CRASH_DUMP selects CONFIG_RELOCATABLE, and LLD rejects the
dynamic text relocations needed by a relocatable 32-bit PowerPC
kernel [1]:

  ld.lld: error: relocation R_PPC_ADDR16_LO cannot be used against local symbol

With both options disabled, the kernel built with Clang and LLD also
boots and loads modules in QEMU.

[1] https://github.com/llvm/llvm-project/issues/255879

Changes in v2, both found by Sashiko:
- Patch 1: Update the help text of CRYPTO_AES_PPC_SPE too.
- Patch 3: Test CONFIG_PPC64 in asm/synch.h, because the 32-bit vDSO of
  64-bit kernels got sync instead of lwsync. Nothing changes for 32-bit
  kernels, so the test on the Turris 1.1 was not repeated.

v1: https://lore.kernel.org/linuxppc-dev/20261224205552.40369-1-pepe.schlehofer@gmail.com/

Josef Schlehofer (4):
  powerpc/85xx: Use -mcpu=8548 to build for e500 cores
  powerpc: Use cmpwi, cmplwi and cmpw instead of 3-argument forms
  powerpc/barrier: Include asm/synch.h for LWSYNC
  powerpc/module_32: Set the type and the flags of the .plt sections

 arch/powerpc/crypto/Kconfig                  |  2 +-
 arch/powerpc/include/asm/barrier.h           |  1 +
 arch/powerpc/include/asm/synch.h             |  2 +-
 arch/powerpc/kernel/head_85xx.S              |  2 +-
 arch/powerpc/kernel/head_8xx.S               |  2 +-
 arch/powerpc/kernel/module_32.c              | 20 +++++++++++++++-----
 arch/powerpc/kvm/booke_interrupts.S          |  4 ++--
 arch/powerpc/platforms/52xx/lite5200_sleep.S |  2 +-
 arch/powerpc/platforms/52xx/mpc52xx_sleep.S  |  2 +-
 arch/powerpc/platforms/Kconfig.cputype       |  4 ++--
 10 files changed, 26 insertions(+), 15 deletions(-)


base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.54.0 (Apple Git-157)

