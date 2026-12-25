Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160339;
	b=r23AbAZsNp70zsueijQk01D7Z3EQ+hEuYYjBimKdgk4aFVP9wQ1nrvLvvb/0Gotuabdx
	 fP0c20HvMUUGdT6oA6ROT0jvDZzMxMrwdUqYxEGSn//FDOmKdJ9Zvx8Be+klXQDQTRiZ6
	 Q5brvV4SKjPosRH7IXWjCzE3cPxvDMDDv8HIiRFXwqAy+xlg3MP6hZWqDVOK/4J7pW6bT
	 +/o9TpO9GGxFuDq9ckuaFszzzDJuvwGWe7gSb7ObKTn37JL/ZyfxLw7DfylEsJ+RIu81l
	 Mha8mdj7iyM/gIfRo18VlicsQN6YOO2w9WADLFm2qTouTkpNjExvEVwGLZtt3SC0V1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JiZiucWRul39ZIziBkagdd+6WcbpXfwSi8lF0fpvLCc=;
	b=sw+lkZaKI2QDjVfCKEe9cFFVKIBdt8DFlb5KsX6yRs8b9nDiCBpGNhPPRebYERzfo+aK
	 WgDPu2vzgBh1C1w4cgHmodbDw9J18oF2mX+Lcw7OeGQrJMUgnnGQ7V6rZdYrWt9WFSDPT
	 rqQjCNCxtPuslva35t3KueeXdF98RX2iq+y4LcT6xEsF6IfxX9ixAOwWclAfYULpImDeO
	 rTbnDtTAacTm5/v2PrDzNYQDjCBvb1XBUQprtH5yKNTFTYP72wYJwSr4sUsNKd+T/qTGI
	 rEYKJHtGUwUiLilKOAjQ9lbFrLFdgPoBC3ftaQUcnePmnhlZMFOnMrpCaWRA2/C6EIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ik9yL+4U;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B466606A337
	for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 00:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B466606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ik9yL+4U
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1935453f8f.3
        for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 16:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160337; x=1798765137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JiZiucWRul39ZIziBkagdd+6WcbpXfwSi8lF0fpvLCc=;
        b=ik9yL+4UrNC8vBvVk5FXC/5DfI//6Ud/L4/OCc3ZqTVXkzdcET1fAq73E0c5w2Fgv7
         ixEORDbdiNwBu5RdV1rAa13c4SDkALiSQx/h+by5DgQRp4Ox2XYadLaLrtfwpK9p3nrn
         bIEBglkcnxdvnULZ1OD9nii1v7iNKMzyUbhvGhzcK5DSXgeiJa82p419/iWMSLRTPbwH
         W8H/+SgVWEcvjnDCxcNLQybOlXMc96RdKOyeCqZ0xSR+Tuyi1FFSHVGaGObJMUit8a+F
         sIcD6Al8jY1eBGBM8j/SZjfWYPOwQk3N/qMBOq/LpjQapEvHNTTB+VvxD+VlLzufWJiM
         Q5Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160337; x=1798765137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JiZiucWRul39ZIziBkagdd+6WcbpXfwSi8lF0fpvLCc=;
        b=Bp9TNqy0TnN6yg3t9PUGR18rySx8ys+J3h+CqdCMBXxNUtYlNJnej+0cabpIl8/GCK
         eX96T8Ppel3WFCRTaRP0+GuLcob/LAvC146NdVoJNeqLF7qO9HLnOqA9JDhWYoQMygrG
         5tMPIP+opFkRsub587WcvIjmGBsnG0jpBmhkPM7JhmHEAy0Kmz2SvnR5++xGTMFhme6r
         P1yD6kDe6i//oZRm/fwq/ywfJgSdGDjb7nH60ASOucwzkO9wMIZlGUaUijc9LKX2c+A/
         RRFeRJWlyPTRpqQ/vPeEHeik5GhNXFQBzpZaAbheA/KMf88ufjoklvleteHV/60KM4Z6
         e+HA==
X-Forwarded-Encrypted: i=1; AL+hErGvQGowciOZGFZ0BmvGi2vv8DXoTOqLYFvKpyBOLnJXvM4FE8UsxP57ewEl1PT7hi8AV3I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbx96D7O6tr9a62JiHq11pquPd3SNoMyqkRLktVmn6SkRFpQzl
	FWF/fD7kciZgA9q3h4zwFUMdGtiVC7GFaDe5Qx4FKVaoqPCmqmdAt+Aj
X-Gm-Gg: AZFdTZfJ+QM5y7lTROFwuAa9RCo5ueUa87VsbIHLUQv+BhokxLsNKIxzbbRlpnnhw0f
	qaPbYh/d3xvRy0Ou0EjYLqBsj+dzXFceAowsTEbAr2900ixqfPibgmQy9ts2hOBr5hXj5WffoAL
	dt23gcpj0dh1GwrkInEjKcU0/gJcRd9gQ6hoMTiaIVFoHfW4hgFVVooPXjihT7PVUwnQkKSHDiu
	xjOy2AmbX7JTGTUJMMnj/hr6hwEaPioqwYQl7mNDAdUcIzjcb5KNqR1gu+Vz7s7CSK5K8fG9Sq7
	fYHCkQ/P5e/67pxyyiNGg8AD0d3naCipXPya9o50jnQDGgd7ArkbjvZkDqYr1UXI89MI0H+ry06
	TAcS99fb9FTH9EzQMjIKNuX19LC9uKV0Iq+7OSwV+oYLKLOVJNlXrj2baApM3vvqnIupMS39qPF
	V+sIjrQWxunR+dTFaIgv6/gHCaQ8yYZEet944STkifQX70aybOkS9wIR6V1Le7vTbOJvJLbRyhD
	N+TNtZU2XImMNcpskI77zt1tvEFhpSFghTB3IbLtR9RxW2Syz0zivs+MkE0Ld9IG81CmPtfu71J
	MnaujTh76vt1h6zUbQXK3Ytriaot1QgWxCS3mG7/oucPOeCkKyZIq73RQx41WnrcDOVAi7W31au
	NhT6HL8Q72phIDqzE0LXxa3UGm1wqHI7ly99hziSg/NmsX7JFLFcKxc7goZwNiiAmtL08pEFdC5
	PCuVZNa4maDO0Z6uYV+7ZjvH021HazXh/lMjTSkSe7zOv+/oqOlUFiN9lqYv9WDcZ8beMLtvhBB
	iXGTZ5DAAKQ5pSlu9plneSj
X-Received: by 2002:a05:600c:6287:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bdcf80af8bmr180131915e9.0.1798160337470;
        Thu, 24 Dec 2026 16:58:57 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm511480135e9.3.2026.12.24.16.58.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 16:58:57 -0800 (PST)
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
	stable@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Breno Leitao <leitao@debian.org>,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	linux-crypto@vger.kernel.org
Subject: [PATCH v2 1/4] powerpc/85xx: Use -mcpu=8548 to build for e500 cores
Date: Fri, 25 Dec 2026 01:58:51 +0100
Message-ID: <20261225005854.61216-2-pepe.schlehofer@gmail.com>
In-Reply-To: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
References: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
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

Since commit 45f7091aac35 ("powerpc/64: Set default CPU in Kconfig"),
clang stops with an error when it builds a kernel for e500v1 and e500v2
cores, because it does not know the 8540 CPU:

  error: unknown target CPU '8540'

Commit 4b10306e9845 ("powerpc: Disable CPU unknown by CLANG when
CC_IS_CLANG") took care of the other unknown names, but missed this one.

Both compilers know 8548 and clang maps it to its e500 model, so use that
name. The 8540 has an e500v1 core and the 8548 an e500v2 core, which adds
double precision floating point. This does not affect the kernel, which
is built with -msoft-float and does not let the compiler use SPE
instructions. With mpc85xx_smp_defconfig, GCC 8.4 and 16.2 generate the
same code for both names in arch/powerpc, kernel, mm and lib.

Change the prompt too, because the option covers both cores, and the help
text of CRYPTO_AES_PPC_SPE, which names it.

Fixes: 45f7091aac35 ("powerpc/64: Set default CPU in Kconfig")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/crypto/Kconfig            | 2 +-
 arch/powerpc/platforms/Kconfig.cputype | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/crypto/Kconfig b/arch/powerpc/crypto/Kconfig
index b247f7ed9..28ab15a4e 100644
--- a/arch/powerpc/crypto/Kconfig
+++ b/arch/powerpc/crypto/Kconfig
@@ -15,7 +15,7 @@ config CRYPTO_AES_PPC_SPE
 
 	  SPE is available for:
 	  - Processor Type: Freescale 8500
-	  - CPU selection: e500 (8540)
+	  - CPU selection: e500 (e500v1 and e500v2)
 
 	  This module should only be used for low power (router) devices
 	  without hardware AES acceleration (e.g. caam crypto). It reduces the
diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/platforms/Kconfig.cputype
index f0adbf7ec..0b566f2e9 100644
--- a/arch/powerpc/platforms/Kconfig.cputype
+++ b/arch/powerpc/platforms/Kconfig.cputype
@@ -222,7 +222,7 @@ config G4_CPU
 	select ALTIVEC
 
 config E500_CPU
-	bool "e500 (8540)"
+	bool "e500 (e500v1 and e500v2)"
 	depends on PPC_85xx && !PPC_E500MC
 
 config E500MC_CPU
@@ -259,7 +259,7 @@ config TARGET_CPU
 	default "e300c2" if E300C2_CPU
 	default "e300c3" if E300C3_CPU
 	default "G4" if G4_CPU
-	default "8540" if E500_CPU
+	default "8548" if E500_CPU
 	default "e500mc" if E500MC_CPU
 	default "powerpc" if POWERPC_CPU
 
-- 
2.54.0 (Apple Git-157)

