Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145758;
	b=sDupjeyzoJk/aTFKxaZdxXwF0knezZOJm6Uudwa4affDHduGlfxcy5d2BPdHsXsKXiIL
	 dNGa5XUZlD3kVoSwWNA4j92z2JRQX1cbJHVSOanwAuT17CtfkxqgyM5osOEZqwrSNzpDn
	 bzLF09cVNddgKDO0hB7W2hcTY2+bzSUyOFIgCooaVn+hHqlcuwIBFxx+WX0kv7TX0f6Wa
	 hO3NO1KnA9f52RgG6STyeio62D6fEZLa2wFLB5rlKa1rX7a+HDKX0pAeid41tPbVurhUh
	 iDZ4+w12p3c6PDBKx6ze/U1EBme8jVFCpLf7Wb3pJaRdUQbw1tw7obOpZZQePWDpUhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ef8kUIlmHIKwQ9ElpQtF9rF2nkkEI2DZ5DqY3mHnChY=;
	b=SIKgcgzADmnNl1UavXXUbAy7wMqISuP9mCp843JoS+PYjrOHSbDO3lvGIk+VRaMlrqzj
	 y5NpOy5O0xseURMZTTPLzswVC+LJav0Wi+prPL/SeCf7CSQCSQlmQSLhUwzzz6E3UqAUK
	 w5SyTPmq83S9lU9qQxnyORfCOUKXYaaOIpCp3KIWM/EFV5hU2VFovWnNaRkjUgC08neim
	 v0TStPq62lQ0ZLY2z474NkHBl2NVsh1JwnDaTZF68C7jPybSoNgH+wTatFeJ5g0OTr//i
	 7Bf3P7Vm+uwLLz/R7DhH1oSd0vJrU1XNA50Bz9oDyxXQVn7PQCL5Yq27xGjwbCYNdOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GdtFRjXn;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACDA4606A336
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 20:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACDA4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GdtFRjXn
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eff4679153so2455873f8f.2
        for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 12:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145756; x=1798750556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ef8kUIlmHIKwQ9ElpQtF9rF2nkkEI2DZ5DqY3mHnChY=;
        b=GdtFRjXnVBz2TKXXzyol6TtNMfhiE9kyjxtzhRzpqmWys4gOL28oGPr/VuS4LxzKWN
         MgIYU6Rvlk95zamVyfZ/vVSfptmpWEtkrIEuGMtSVUqu1H80WJ7AzfsKfCsFc5m6uYzK
         KHxkxnljPpeVfsKVENeTqBkFZP2rcZg7ghFWRfUwpbmexxd+Tb9h4AsoLv68tuzioGPm
         G8ySnLpTXRsXK29CniphSOna8yPHNUb5ln4Lw9u0Y5AzmnMk9CjYCXBm+NwUayZE/B1K
         083BBM6TZJ2v8HJeVN7oDexAfmWL2y/DgpWVsZTq5kvZOX1F8OtqjxNaIGiISHffVfRy
         W7bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145756; x=1798750556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ef8kUIlmHIKwQ9ElpQtF9rF2nkkEI2DZ5DqY3mHnChY=;
        b=BqX27ogL98jq+a6lDLgVsFa4BsO9tPpZYUPFlXTb/n2OHyIllHLlyCqX/LCVX5ps8w
         rbCdy/R5fHQrNc8AFSOamw8/zBk/Wci6QTADPHJUio02bFANuJOE+u8etSBtPrDuOwE7
         tHUy1mcSg65RzgCgBdzK3aqfZ1CbXq352cfpRBvNen/VpFmKR6LXkxRencyO3VT9ZKTP
         EVhWB7SNfvSB3pPg0nmE1Ew33I9EYvN7AO6A5qQIdTqd9ruw0YF+WW6HK+xU7jA9oE36
         MLQ6InnD7NcBNCKY96wNY98eO9u7uRTZ1rCL7BIUMvNFtaAqa1YRfX0VDMOqRexa4PEc
         qAoQ==
X-Forwarded-Encrypted: i=1; AL+hErGoYmi/mxr3/ZOMud9KYhGYJRla0I+ngWwMEnZbuVFJVZlIq8mJGB2bSuErRy4fhOfMo1g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuQW/+dwE2Gjo0wdla4nt9QH20RIDYbRFAwj2+V+aG/SvfqOIa
	545VhtW4lWqFqbz9joCFBnFdRmYm68jHD7yVhCTgQcVb1EJmCjzeecX6
X-Gm-Gg: AZFdTZfM/5PKZV2x4SKzCTKV5TOnOYz+JLPIYC2X2ACyQPn6o7wTrf8wbR3odFflHgc
	SCv2ROVBE304fN/opy2fWqWRteMeU7z647I4ATT8i/TSnQ1PcmK9b5eMwjeL6X8eLUAODx/W51m
	e+sVD0fLX5LuBtZIsbsoI6/bCW3tdLQP3uRFfkkzjuf9FC57IAbPuPc4TJlOw22J4JBLbAQ91mN
	Q2n0pwdJbolYSW+yTpabWoJ5tw2N7mWJuQImtXiulUOhfuP6BtO49fgCbW8PIcNKmu2chl18B/N
	XRcOpuCrKrs9DKvfKuJmpx21nCGVdRCMl39mXS+tVjdoXoqwEhPhZ+qmt3al3LaB5+UqP+t70c6
	nERIN5LvMUzsqf20uKMm5cfUwiD6YEmFflkBgGr7bhj55Qa2uLQ/YnRycppqjM6yNsCOn8xQpbA
	iOgGysSuGXcWdNtmQBIkBX36Kq7mxgoQsGhebiHpbVwGZ4w7Uu8WLTXekFD/BDtrJ6QE8lr0V9L
	ZTKjOmYXwvFZgQc/GHMiaio2v+TkEI5QJ6b2xotoB1tkWrPX5fnWAwnaNGBhP65VxBnwkoL7RXA
	543CVCThJWZhLbu2gjeTbsb20bRCRCfpKPW8lpApBsx9gF66fXybkwDfGSqY7G5qjFM1G9Ic9lh
	DkgCwRjRFYZA8KBlZu/CkiB5e/48XXHNHnmKnKRin0pPzs8OzGb8Kx02kPcn1YDSzCt4LTR+nGR
	dJEOQaEyTpI5gp0GGbHhvSTcYmWUDWvK6/+TThQmBWYgqDXGiesc+vFp9unMPu70DPkJ505RF9x
	64=
X-Received: by 2002:a05:6000:2886:b0:4f1:515c:6e8b with SMTP id ffacd0b85a97d-4f1515c7304mr4457252f8f.41.1798145755965;
        Thu, 24 Dec 2026 12:55:55 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm19283151f8f.15.2026.12.24.12.55.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:55:55 -0800 (PST)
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
	stable@vger.kernel.org
Subject: [PATCH 1/4] powerpc/85xx: Use -mcpu=8548 to build for e500 cores
Date: Thu, 24 Dec 2026 21:55:49 +0100
Message-ID: <20261224205552.40369-2-pepe.schlehofer@gmail.com>
In-Reply-To: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
References: <20261224205552.40369-1-pepe.schlehofer@gmail.com>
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

Change the prompt too, because the option covers both cores.

Fixes: 45f7091aac35 ("powerpc/64: Set default CPU in Kconfig")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/platforms/Kconfig.cputype | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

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

