Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160342;
	b=A/xp0l74Xme49w71iW7urwG3iL3gYJlR3lFtxpxmOYUDJHN09MLcr3w4RPojQnyGh2zC
	 S5fKo/ixvz+gWVX61yJdsZ2FxHM8RVqdRO9nyD+zLL034I8A0mjtbKk/1xUHq4W6gc1C/
	 fLYtShFvdlNTlNb0iopxtQWmfr6krZzN5ZmNv/Zy8TZLryDxDaEOgvwxB71xKMYZTFVbc
	 prHZXhDS0yOuuJyGNgNjWpP39NsOiV21xkz2yg77JprYeAYkdpSRcYhTsyNcg9OnF/1gY
	 YUjywKoCcaaW2xRm4J11m6A10uL5NWjppA9vnckz9BgfV8kAWP9QnFxbqFmhqoZ5bzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
	b=f+5HuGM7bBoB4MvdlBpHqOHN0RL1tGKNMPYY3D3OF6U675oOTnoFfha3fEyEn7FuTKMk
	 FnftoqRydDE2GlIS5Y1ZPgJsW07A6onDKcOyQlTqAzJIyxgUJ0GljrzAwxPX9wRJQ0QK3
	 pfiUc1D5kUif4cWYtSHQ6euG9qPsujO2JD96H7aGwAO2ISwUakPbHgAhUY2y7ockof3Rp
	 z6iMZwlLamC0/0vw4q6RH5kaOOYJ9EsOW6Mg4g4yCnOvK3KgWmKGMor6MGDQyPt8Vt5DV
	 S7H6A7DVHuURVgEIFd6GF5G/6VP/5cuuY7ogHlr7YgGI12aAYt/Up36HjkPMYRFVYvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDvzDB5C;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 905DC60A2600
	for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 00:59:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 905DC60A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDvzDB5C
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so21966695e9.3
        for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 16:59:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160340; x=1798765140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
        b=XDvzDB5CgpHTUjWJqIST2yNGBMAUQ9fIztoqHSFJeEWCXEyfkANaWe0Jy5BCBqGAGr
         ycoNvuzSjezr7OYYKCOT1z353uW3NYWiBEZAnx6SvZaKUr3faLGf9XWNa0X8LZZskb15
         hY/tSf8ekL2cw/ZefuwHV2lG69rcpAeonwZoo5mV20gy6L56dyYVn8///csr944qa2LQ
         5XpDwLP+KbXl2xHqjVEwh9BUoa5c8D0wsdXekgIcONDmXp4GRrTFfznUinVa4L2sxJwQ
         wGLyMmJfh7aFPKi+f45vECrZ59hNx3fsL1CsxRicKJuM6+65j4QjpMErQedzGLxkATtC
         FNxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160340; x=1798765140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
        b=IM0yInvCEBASQfydNu8BM18EWjmq6vrcJuheX0q4PaPyy5WeFr41DHiIRdSDD3H5WU
         ZrxyFGL6F4wJMXPN8XXHInnPDqzW2VZzBwzv+cOkp1p0u5HMSqyp/JWfOPSDLU0a+Mpt
         1eVvHD2dHlCrtlOw79gMWGVxcPRTel1HnLOjLcB4HEgkopHM3+e5p14EvUGYxDYCKJoj
         bqhx9JM+vQh/yHvhFLqzg/g8qiHm6c7Lj8mkh8JgfEBNrtPQPZzQGroxVeZDGcSSVOI8
         d6o0V77K2nFukXePzV+dh8CwHM2J+wS3D4Ct86T/3/Mk1cBuvDa8NWO4TfrgYWf19k88
         MJpQ==
X-Forwarded-Encrypted: i=1; AL+hErG3ov7/yt3oiySqCi1jUbjSdTvx2888Z7QeWuQe7Ui0wtJwLNppgKcBbKCmbCB9u8cKEq0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFXMpejUYte6Ilu34MAzeB5gL0uBYNY/Kwts1ZzCLQ9do6XDTY
	YTUEnBowDYZPEzlFu1OQDsNId61IbN71/OzM+AoUAiY7eeGLiG3MCNl2
X-Gm-Gg: AZFdTZdc/45oXz/dhdbz1HwrHzwwt9t20qfszsp4KXHp4AfYZpD+vF29c7AOKqUi/ZQ
	SOtfr4atjuGxBROThLlIVJPFndOnxEDlydSOgMpixOZosxMu196+L0D/au9hcmb5laSFED1NBss
	IlLLlT4+hflWXBdfZ+U1cCSa7AFEJ8uL+7w2RkRTOTxrFUIkf9hDOPM8mYvg6satUQKo/yj1c7m
	16cQhsQJcyu6tZlMQytGXJQGcabA+XT7vx3sAP2NTTSvaWW+g3Y7ndNdGHc4KWZmfHNFA8JHIPU
	N1AYrgIjeVlLJtCockvp0FWV/umyhpMRrobP3sWRtceVsLgsT76dc2FOz3h8q+YiqG+mSAFN/rr
	TGktEqpESOkO07srZs2EQffXvCMbUrtmBTh/Xj258ro4UoFhCk60lYVa/YRWZyj9GXejvXbypfE
	6IKsTzUQA3LqN8ciJZ1BI6lkRlGEeuMD7I+deNZcx9yV9StQBojjkorsf0I7UyHwf26nYgjj5Za
	eqgXkFE5aRy3NaCxvQiJVJfGNlxy8kx824bzlHeDetOEDKkMZtcwxypy2LoTmuFV8hlFLAL5xiS
	v94uiFe2QcCv7SeXxFa8vkY6oD7fWsReDLkruPQAmV/d3xQJ8UUXPodlhs1DD+vApLN+0CwL/IK
	roVddRSr92gRfIyVDi163u0t6RxyyIdMD7cAB+QWq+PGXgXEU0YlAgCWtBBNpRTx7yveLz1RQ7U
	sFZsYUxQt/uxaO5IxITPAepue0QDAF0rqZRG6tq5Ac0fi/+yvp3ODQsqGMZw1MlO4qN3b6DpggO
	lQ=
X-Received: by 2002:a05:600c:c83:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bdcf8a0cddmr179540655e9.12.1798160339987;
        Thu, 24 Dec 2026 16:58:59 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm511480135e9.3.2026.12.24.16.58.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 16:58:59 -0800 (PST)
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
Subject: [PATCH v2 4/4] powerpc/module_32: Set the type and the flags of the .plt sections
Date: Fri, 25 Dec 2026 01:58:54 +0100
Message-ID: <20261225005854.61216-5-pepe.schlehofer@gmail.com>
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

The module loader expects two empty sections for its trampolines in a
module, .plt and .init.plt, and sets only their size. ld.lld has its own
.plt section on 32-bit PowerPC, a writable table of addresses, and merges
it into the one of the module:

  ld.bfd: .plt  NOBITS    AX
  ld.lld: .plt  PROGBITS  WAX

With CONFIG_STRICT_MODULE_RWX no module can be loaded then:

  nfnetlink: section .plt (index 7) has invalid WRITE|EXEC flags

Without it, the loader copies data from the file into the table instead
of leaving it empty, and do_plt_call() can write new entries past its
end.

Set the type and the flags too, like arm, arm64, loongarch and riscv do.

Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/kernel/module_32.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/arch/powerpc/kernel/module_32.c b/arch/powerpc/kernel/module_32.c
index 61152deff..d367460a9 100644
--- a/arch/powerpc/kernel/module_32.c
+++ b/arch/powerpc/kernel/module_32.c
@@ -125,6 +125,7 @@ int module_frob_arch_sections(Elf32_Ehdr *hdr,
 			      char *secstrings,
 			      struct module *me)
 {
+	Elf32_Shdr *plt;
 	unsigned int i;
 
 	/* Find .plt and .init.plt sections */
@@ -139,11 +140,20 @@ int module_frob_arch_sections(Elf32_Ehdr *hdr,
 		return -ENOEXEC;
 	}
 
-	/* Override their sizes */
-	sechdrs[me->arch.core_plt_section].sh_size
-		= get_plt_size(hdr, sechdrs, secstrings, 0);
-	sechdrs[me->arch.init_plt_section].sh_size
-		= get_plt_size(hdr, sechdrs, secstrings, 1);
+	/*
+	 * Override their sizes. ld.lld merges its own writable .plt into the
+	 * one of the module, so set the type and the flags too.
+	 */
+	plt = &sechdrs[me->arch.core_plt_section];
+	plt->sh_type = SHT_NOBITS;
+	plt->sh_flags = SHF_EXECINSTR | SHF_ALLOC;
+	plt->sh_size = get_plt_size(hdr, sechdrs, secstrings, 0);
+
+	plt = &sechdrs[me->arch.init_plt_section];
+	plt->sh_type = SHT_NOBITS;
+	plt->sh_flags = SHF_EXECINSTR | SHF_ALLOC;
+	plt->sh_size = get_plt_size(hdr, sechdrs, secstrings, 1);
+
 	return 0;
 }
 
-- 
2.54.0 (Apple Git-157)

