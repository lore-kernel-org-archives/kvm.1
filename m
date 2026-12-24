Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145761;
	b=wwOH4wbVOXDrfCsGFRMy79pHgiqOL32PU4z5yklT84r0ZLQsFD0YuBj8bc6Z+xmsp2zz
	 qPmqI22NcdlehakXe3GPYAs83Q6emtBdtYIKFd6osahHWgkudM+jqiAMI+tl8w9WPUcu8
	 TX/yVFrh4GI2CBCE4r7txlFJWwbuWASnHazBGl62ElRRZ2DWCrHqBPCn4qsv8lbVtGrei
	 aqKUCBr8EOIZeJd4mAbE2PMn2tLSA0ySzU1j2VXoIMr+fWwlAk2Z8EHVeG/fIuPl58lwp
	 ReAILW4JWwLMJChsDivAGQU2ysVPucMozHj0XQHfIe0QyVNsTdI8oWnQ2IgeaWutbQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
	b=ypQGsow7R3PW6wEzIhtRkDg+4o8HlK5Pp/9MZr/y+GZV3HsLzDz+p6IGQPvdBTkOyIqu
	 cBBogwW4Jx7ZRcwQV7IXGyT5YFeq0qhRc1Li8SuiAh3kPRHMazV1FnEAzMI9Kr5X9EHTU
	 aicUmMHRmP0k9XborcoRMt1Rf06bXJLxpMIuGyTq41csRFBmblpMfAUjhkit05jguy1Qs
	 wE/nvb7A5XesyCpzrODW/GfqFi3gh/b2VnF02eH/f9yEtf5edvKtxOqKuk3Ud2/jTNdLJ
	 G696NZ38F749gnpGrbCKUcHFvPOqUQMdtARyBDUT2zMUs7ur3s2u1vyKq78aX61h8Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmyNKgKG;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36901606A6A9
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 20:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36901606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmyNKgKG
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so24056315e9.0
        for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 12:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798145759; x=1798750559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
        b=BmyNKgKGBbs9SzXkhGvFIU6kPgwMVlOXOcd7gAFPAEits7JE5JFcDBxZJ0xt6vsIhz
         RnLxXiKG4FsJs8sxVWc5HfxpK2E/chgans8WBJPA+nDQ0mayzl4rpPWAtNuc5sqR9MYs
         7JAr/uDiazMY/5V8bg8ATnU4H3XUbPlBaxV63UTFWrzqkLVx3Ha8MeCXaUb5z+W13PDr
         68PaYUC6sL5Ikbxk5eq7sO8J8H5QoHgHo292O8AVI0twaqGYWtel/Tt059aJJxHBiYv3
         d5VDFyu80D04uzQliANd1hyLc+Steii4LgqRqtt8FerPqwgR4h5HDkT8gIA/iaFAJG/2
         70hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145759; x=1798750559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
        b=OBh9dH/7f41/Fykqy5QIqN+37IeLIvGB65uoiztrBf2nwm0SjdEHimScSzXY8G/dRQ
         i5uHyi2k1+pZ2iDAvzBK9Cd0LRnhkz2lRvojEt3COqrMToUFkldSB0sVqAplpo5tsNS1
         0mnZK8kz1xarbzusc2dk/ghP/FMzbeD86Sbjn9tpbEGswjYRbuCg2fCDZ47M+0tspGRY
         cbbIogVvgIX/tjNBhLqilUT6E/FzxQybhGNSgg4Do9SrmYFxbhY3YA+Z9Qc4E8JS97Jq
         fF52rEq94wkoH9QSyFXLqF4q5J9fOpktjc9/IeNoILvp0U6bAlTrXu4jPt80HsO3gGH5
         Ozhg==
X-Forwarded-Encrypted: i=1; AL+hErGKpIf+RW2amblh8r72miJjCv/kcADRg7UEXf5FtQsJj3sIT3aygx1uiDhqw3enVMSYWRA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHA9bpY7On+rm7yB2nVoEUazykNYJsRtUzuWQiRex4rskPRu6Ei
	mXg0OMPS+tYyEUTy9fxfE3kSHV0gvyiiR+fJY/D2TLFHzPuTOeO1nlff
X-Gm-Gg: AZFdTZeinC47b74oj990ezOjZWOTJhzlJkUIIFhiyyturBNYI7dPByN6Qa24QUwSHJN
	uYW3f4ghwnrmxxlZVPRvmBKqKwyI0og1ujtH8jtKJlTA9kECP1AmUU/DDszYEm13izVSaCRVP0v
	tGD0uHnVfK/+n33996QmEZxSFI+cGyF+sIfqIy1oFGNVaOmpgz7CTcPBpJsMxlUGpqLnIfriI5w
	lMiDx7xDtDJChgUBMCsc107g6W4TOW6IyyS5xSHwLdYDWDh4C+OxDSUTckvuKskPtuNDi8YwruF
	Jq4b8khGE27oiGFOPWWGGVr5BtBzD9AMoQjKjzD5mpZ3dTp+QWWFofKCHMUCgegJvzdYGzioqiU
	IByFkTlNpczA19kp3/Lq0h0jueHtN1m0TovirqZPEobygYAdmimUCOurRLrV/POvXFe6vIb1g17
	sKBc111LTmYFTPVupl/Ahnz/XPaggpGM2K4uhBT8zHLl0iTt4h61sw8ACKzNirc08schyQTTDhi
	PiJLa1XWRIVfErXX2aF4SwiRIHee4dGwyI8iorCXrtFIgrCV7SvvmyVvMP+7fn4oqkDOBlf51Jm
	DtCON+FV5fE22PMNfXCvKY3VrdGOHGNK21DNjLtNv0Lb40+PAqkl8dSV7alvL7jE6ksEnV60kmV
	sBXJuoaLpnKm44ZakxYGxjK/fWSOSNYxvofKFIc1K6JLMnXrD6edVRvBcGjoBtG36aSc7+iFMl1
	phgSPZKbweM8+z2SIELdNwiz9usIpv08sevWIuaweZqtu2pz0u0YuOFsXlPqEf5VvSvrOVTrq7a
	UTu0r2IhQo4r6B1zk6Ya0e2
X-Received: by 2002:a05:600c:620c:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bdcf8e49ffmr189708795e9.30.1798145758581;
        Thu, 24 Dec 2026 12:55:58 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm19283151f8f.15.2026.12.24.12.55.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 12:55:58 -0800 (PST)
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
Subject: [PATCH 4/4] powerpc/module_32: Set the type and the flags of the .plt sections
Date: Thu, 24 Dec 2026 21:55:52 +0100
Message-ID: <20261224205552.40369-5-pepe.schlehofer@gmail.com>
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

