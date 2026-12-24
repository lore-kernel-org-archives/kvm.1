Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145757;
	b=YAUfuKXktmcdm7qXxsFzg3To9o/Xvj5zNmtf4CoKxLFvPl9p7GfWVWC5nFfubdfMD4W6
	 5XpO/05pbu43jQXJ3mC6ZALPmPeqCxqo9ue20zBUvi/H3dNJbWo/b3FoWFEXbYlkGys+I
	 8s+eRGT71UjLv2XMnoF7aHGKft9uwuqPBpnEjVlg+OPsHvYvQi81v2hkOnV4JVRiCfw5J
	 FUnsKHsM188Qu1QEeFzsWQRmgd3oo9DDv2sZeb2BTHwVGsbZ6ZvMxw/ZM1zGSjERWn3FU
	 hYZxF1S3hrvuPw2x9oOht5YECNJQvJTcW7TcZM+iKwvmrqaFnSbdDvxKl+jiYhQ4L1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mSFBN3eumY9dXdvCdbkWpycFj/ZhNRdd5XHBX15IPq4=;
	b=IrKe4Uzi1GjyKE4yLnUilFC9D1vVUr8M8/rMpEWvQ4njO+wzNnUdmzS6Con5GBkp/j1z
	 JoNjtIPeHm7AHbnVCJqYaVPW4OuiNSnhv/iJRLJgEOuVFqB4HCYHzB2yr537ZmXf8uMPD
	 sWEGVgF20K93bsR7agZQZUsWliJWM/wUfIsvPItGRyAgr4R4j2tgvttco3jjITiufnRS+
	 hfGoAgas8nC/ZtyNFSiG0Xs8S4rB/YaLKUthZxc7YvQmvtjyomq6qiwji1g4+DhB8zbJ/
	 7JHzFp42z59JsYttTvY33ugSrkf41KkVZkzvHu7QFRh2H6WhAdy1xhMRz2f+NXOkxYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="x/Bx3LMS";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3AD4606A320
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 20:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3AD4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x/Bx3LMS
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so519119f8f.1
        for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 12:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145755; x=1798750555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mSFBN3eumY9dXdvCdbkWpycFj/ZhNRdd5XHBX15IPq4=;
        b=x/Bx3LMSIYiv7GpXTzNekwyTK6HIkQOgaKutwMeGWWS8k+zkhZshxXj0zaJscGtp2U
         /FUe9joYl7pJaWpTmBivebnD88LwJeflpcNHFd/81qxbWqJOXOw6soe/NTbBUaDPzotY
         XN6cmGzuI7dP8FHmmcloaOEgID4ccMWVnlivre2QOT9PLLGa8RbxxhACehnqKinaRb8e
         wbmYB15zTDeU+KaElSSoBhcy020aXAii7iakitzHnAktftPWznScwPa2iaIjBLLOdfwd
         l6zwezthkGCqjzwG9G/b6RnU3fA+YVfEgzxr6YmN/YIR/IBJRGG9BwF/gLowmzpkLdvO
         W1wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145755; x=1798750555;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mSFBN3eumY9dXdvCdbkWpycFj/ZhNRdd5XHBX15IPq4=;
        b=u3spp2EyuXHXJJUV1/pXXOoNRFMesXEnry0fMXwNVMtiov61fzuBACRE+zFz4KY4aO
         2/mPK8eodaQO2uAfnk9c0O0qc68OLmeGig9Cb1Q+2+gJVVoEvbrYdY2fYLPq0QqtAe58
         VXqJ32rFCYNjm3PtMn1yGi6twSeEB2OWEX9FBWjLUK//kiC9bBkj5yzZ0jWbHdinxzRI
         9WCn74ez8skOi3lFv1fghLWBYUD/2Uby4AihCJ2mIShzUj9eEKIvYkNtEk2AdUzO0WUU
         rnwCzr+Es70rJIZME21hd+J/aaDhakKEli4p3jeDm2t5WZgs5uur14q4HpJDNfzc4g5C
         LSoQ==
X-Forwarded-Encrypted: i=1; AL+hErHB/1YRUnssdMDUzKVYiJF2xn0LUwpq+wg340VKHu7J3EucYtEu/LhLlwxnbz+FQDdZSeY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXPiFVkhwypim7NbYeMFi3oVCH6h6+NZyXRrVnXZszr4mvcGEz
	1EsEmIxcFvsqEv/m1Dew0xqvdj3l5yQo0OiJn3Alhez8HEJ9RE5MOS+S
X-Gm-Gg: AZFdTZdtCtxM+rgVsTn+w79i0F/XXDiMWnFi06gZnhlQBKdpXCZjzF+Mfue++mHI5MR
	JZUB5WT5pDMTNubAMYpUjBvqmkiNdusyB+enrb7GxhGo8AMUcKSGeYXuDXTCbSVmKSd+JAxJxhO
	bSRb7o6rnNrTkzVA+C7PH2XM23Rk5eKDIit3FOrksRPO3U90vFnY84sADm1YpU2jYYZsgZB1Yh8
	vbccZiEjzDhjM/TwO+CfT5ic5k/5azXouLNVMEfdZaSPBE0qt46o0O+3hfka4Z/eiElrv/wLK/k
	JY9cD9N1AWvsKZu9gixD3dDWwgNmmcMgi+9VoK7vvNNKEFYnE7EKNKxO/u0BokGUfTKoop9L7mr
	n+pzp4th2uQe3533BlwBqoaLmR/ljYe2hvbOXzC7DtZMXKNzElUx5QMy7uoOamljO9jKxdbDQI7
	vKpoDxJ2fQRRhQK+lD+WLF16OtZ2WMVmr/XZm96NTsb+5yb0jELgbRF+/AuoLaNaG5Kui6x0G6w
	ypenyE21QhKGzx0MbQdniscXWxF+ge18O/N/Lz53dL3xtkbr/VgIuLeRrLdJ4MekzV4A5+vk9rr
	uXo7IYF3D3NSqLaXQPbh03T0IW9OIOIhvv1Yyx+GNzLXpjBj73fOXdhchNGl9LNPf0xeQuq9CFh
	Wh5mVcyrN7Es1GA4vdP1r5TkTIpq//MFMNu/WtB/mMTpnsFXmfKSeJVv+nnOYmv6d/Ff4YpPdEj
	Tpka8nHVap3wzPQ/h+f8wsqI2oK7yIwvf8/3I9mteqOB8odqfeAzg5DAK2gsVkfHj39kvtImpoH
	sM=
X-Received: by 2002:a05:6000:1868:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4effe8ba48fmr18077639f8f.9.1798145755069;
        Thu, 24 Dec 2026 12:55:55 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm19283151f8f.15.2026.12.24.12.55.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:55:54 -0800 (PST)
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
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] powerpc/85xx: Fix building and running e500 kernels with Clang
Date: Thu, 24 Dec 2026 21:55:48 +0100
Message-ID: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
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

Josef Schlehofer (4):
  powerpc/85xx: Use -mcpu=8548 to build for e500 cores
  powerpc: Use cmpwi, cmplwi and cmpw instead of 3-argument forms
  powerpc/barrier: Include asm/synch.h for LWSYNC
  powerpc/module_32: Set the type and the flags of the .plt sections

 arch/powerpc/include/asm/barrier.h           |  1 +
 arch/powerpc/kernel/head_85xx.S              |  2 +-
 arch/powerpc/kernel/head_8xx.S               |  2 +-
 arch/powerpc/kernel/module_32.c              | 20 +++++++++++++++-----
 arch/powerpc/kvm/booke_interrupts.S          |  4 ++--
 arch/powerpc/platforms/52xx/lite5200_sleep.S |  2 +-
 arch/powerpc/platforms/52xx/mpc52xx_sleep.S  |  2 +-
 arch/powerpc/platforms/Kconfig.cputype       |  4 ++--
 8 files changed, 24 insertions(+), 13 deletions(-)


base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.54.0 (Apple Git-157)

