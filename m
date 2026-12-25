Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160341;
	b=z19NChQb4hCA8JI7JUKHHBIWiGjxEOFcryMa5FE1wlmC7R0zSVhRZNHFbxIJBDQwUBUC
	 mzf4p3mrTvYnLHGXawWCjTb4fPVuWxtgT2f5MKr5eg0wRP9JNZCUaMcxmuXRJbLOrkV3u
	 O9s63DgO7HK1j+LjyHgK+3XGxu1DqYFmrFAhFQ7ALg/sIYKmM48lUDpjS0OmbqKhW9OoD
	 pv3XRtXFWnywCfpCQsvm/jXiJ4bObny3PYuYPOqKPDYXHWJxTws2IYFDQB6LWRiFjTL+P
	 ZxeXOi9DAPym0Es5len9gr5YPlLSO3hF4LflD2N2yBz0T3/KMMnU1sfhF1a5mefysYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lCVcwTMceMoYMUybILvcOt4/yqb9SsCpj5lZSeF9lwo=;
	b=vtMBBcfNZX5OOGy8jG24C8bJoNihVXbR7YDN6ZXZtcr5gQ9dlp5MO+wtRLCHi+o+0yeh
	 5lp/aYdByWYiw7+t6Z4cE+HrXKpQa3Y6pNOkO30Jj7p2m19EdNtgTOPc1KqwtpgUVmj7H
	 pzwPFQ+1DqnlBLfoFOX2Vf6pt78Swk63fdfeRK9cTbB0oGOSfZmAaH449f2FeuKr9tbU8
	 HGjuBf4rDESqfldyM41Ghm2jDw6gHAa6uArYAyWLDs9sspgNUs+MkXjfrMYTJncQhrN87
	 xkezR1DP5vbxUDRbJ/ogdSbLXdkTN3fMrESatkg8uOMlUF8OLI7z2DnoeJcXUC7Ol2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZhDf1eq;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D41606A6AD
	for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 00:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8D41606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZhDf1eq
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so30813345e9.2
        for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 16:59:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160339; x=1798765139; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lCVcwTMceMoYMUybILvcOt4/yqb9SsCpj5lZSeF9lwo=;
        b=ZZhDf1eqGcJVME4bN6lYk+tygsn106GzFotE93edR11h+jr9cwTD9bVovsJIFgxFeq
         5BYvEDsiPRVy1fbXP+xF0dYX0gj7Z2iL06C7Hpnmejuu6nEztO/SoiL8KS6vVnX7Ymyu
         uU5u63uBPR4a73ka5rZNB4qvWZLzQjrQfGrUb1k3VxNrds1qgKRMykf48dhK7GZy7n7v
         F85nz0ylULCekSoNVXZpgsE13X2w/TKC0L9g1gwEknAxQqXCfGvLH7VKZXLybIZukLwt
         qVmZRnM/ekD/DyMcyVyNXIgeBb86BifchI6OpqfsM/egnL3M5tYUmUtfnO9BgS2irFIZ
         V0gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160339; x=1798765139;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lCVcwTMceMoYMUybILvcOt4/yqb9SsCpj5lZSeF9lwo=;
        b=gRyh0rchvJv5CFR8GHTycI6y2+k0X6+cbUxO+FtEvqkOYp4wIB1BcC5e8Hjqun5qEA
         AmyGigG4V21TGniGsSRVGH2Mjv05YIk9HHB0MKpXODw0Uh7yeh1T5AZqhc3QcFAFRXDr
         w+yWGls9Dx9JfJe4CPMY/r4lUU6jL+kw91yaW/44XZuzLzPcQ68oWhtEwknldu+uSXEG
         L47xboDg4xKJczVjpVqSqnmcpI8aJDw8gF1BuqU6FSaPxwE9J++sOklx+qGONc2BkRgx
         Xfi6rUDcQG8V8sm+mt1014His0+2MxE/npk7fyvhzfUcmuHfHLcrAlwt89+vnlOm+8AN
         dr2A==
X-Forwarded-Encrypted: i=1; AL+hErG2ZRItNYrp+44ZZ1UNDa7JBLs3eQlojajrI6a/3+wWVZyNOzR3hZpVHfwJxKRu/R5x2rw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHM8ephe5V9gf1KV5L6WUSnw6fK0y7Jp2Wk6xkvhltQhnXztVRO
	BhR/WYyvVoBnqpkNo9H/xQCcJdPRpKyjaDJK6jtHn9aidNNCVBZCftcj
X-Gm-Gg: AZFdTZe6Bg/rKSDf7JS/Uwn2oWYyGx/RN5n+kYjMfld9momjkuH2aqDWEK5hczAfDOE
	m7/jCi6EIMt0hCf5csMhyyezABC+JfZVsyH9pjFjef56jb+j5VVpSLeXmyi4Z+GiGFK7XmvvLDv
	Mfx/ythIghMG3DaRA+CbVsOA5r8oPlOEdDBG+p2IaJU6LaLCS6rpdtP4e3oq9OZDJmvYksBGR1f
	HARGRUdthdWAycrpRfXiGiJP6IUr8dEWymQ751m/jjcRZTb6koq6J2v3D+Yi6+p7/SPJLoyAbUX
	p3K25MqfAqT4/uk5V8v302m/elOteSnira8O1Qg6HiF9LFBKavmZJawvub8/x3YNWQ/TE9x2LkT
	8gKbs96oDnHHeN0DS/kOpFBYRUDbdlzuH0LLtZjVQ/sg9Uw5aeN1GYiweiUs1zkw2fqc3puIPVa
	AzFpc6o/Czr9o1WSc2TU7OvNka7CZO2JxcCyLbxy3dz9FxkRy7rds6r1V2AeD2eVlOzHuFld08a
	ioEV11BXcLyZ2wTk5T/6PNYr0N8c9I9DGDddUlFLGiWnkNC14CL4p8eyW674MgotNoCaGDarS2x
	gRKhSnAjgMOZwqc8lJHs61zVO44SMJYOXxfEEaeZFPQOtN3u+VX8SEXzyART2+h34nXSvcxFrX+
	dUE+n81j7CCZqyAuefENYkydauVO0y0gXMjTD4VNiFyRlgr3PV0OL0+UO/qaXKlfWn96bA9Omh3
	/8pj4/HpgqlJwQ38afSswVXXrujpHr4HR868PRFBHqDt/XGa8kbhNi/06KhsqOaW4pp5VdMKkuV
	kM=
X-Received: by 2002:a05:600c:5704:b0:4bd:8348:62b1 with SMTP id 5b1f17b1804b1-4bdcf8aa300mr130769975e9.13.1798160339202;
        Thu, 24 Dec 2026 16:58:59 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm511480135e9.3.2026.12.24.16.58.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 16:58:58 -0800 (PST)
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
Subject: [PATCH v2 3/4] powerpc/barrier: Include asm/synch.h for LWSYNC
Date: Fri, 25 Dec 2026 01:58:53 +0100
Message-ID: <20261225005854.61216-4-pepe.schlehofer@gmail.com>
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

asm/barrier.h uses LWSYNC, but it does not include asm/synch.h, which
defines it. Before barrier.h was split off, asm/system.h got that header
through linux/kernel.h. When linux/list.h is included before
asm/synch.h, list_empty_careful() passes the word LWSYNC to the
assembler.

GNU as takes it as the name of an instruction, and for e500 it turns it
into sync, so this works with GCC. The LLVM assembler makes a real lwsync
of it. The e500v1 and e500v2 cores do not have that instruction, and a
kernel built with clang stops early in the boot on a P2020:

  Oops: Exception in kernel mode, sig: 4 [#1]

The instruction is in finish_swait(). QEMU executes lwsync on these
cores, so the crash does not show there.

asm/synch.h tests __powerpc64__, which is not defined when the 32-bit
vDSO of a 64-bit kernel is built. With the include alone, that vDSO would
get sync instead of lwsync. Test CONFIG_PPC64 there, like commit
1f1676bb2dd5 ("powerpc/barrier: Use CONFIG_PPC64 for barrier selection")
did in asm/barrier.h. The code of 64-bit kernels stays the same.

With GCC, e500v1 and e500v2 still get a sync in these places, now with an
entry in the table of lwsync fixups like the other barriers. Other 32-bit
kernels now use the same instruction here as in their other barriers.

Fixes: ae3a197e3d0b ("Disintegrate asm/system.h for PowerPC")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/include/asm/barrier.h | 1 +
 arch/powerpc/include/asm/synch.h   | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/include/asm/barrier.h b/arch/powerpc/include/asm/barrier.h
index 9d2f612cf..ec9a3719f 100644
--- a/arch/powerpc/include/asm/barrier.h
+++ b/arch/powerpc/include/asm/barrier.h
@@ -9,6 +9,7 @@
 
 #ifndef __ASSEMBLER__
 #include <asm/ppc-opcode.h>
+#include <asm/synch.h>
 #endif
 
 /*
diff --git a/arch/powerpc/include/asm/synch.h b/arch/powerpc/include/asm/synch.h
index d0e9765de..ef5b941de 100644
--- a/arch/powerpc/include/asm/synch.h
+++ b/arch/powerpc/include/asm/synch.h
@@ -46,7 +46,7 @@ static inline void ppc_after_tlbiel_barrier(void)
 }
 #endif /* __ASSEMBLER__ */
 
-#if defined(__powerpc64__)
+#if defined(CONFIG_PPC64)
 #    define LWSYNC	lwsync
 #elif defined(CONFIG_PPC_E500)
 #    define LWSYNC					\
-- 
2.54.0 (Apple Git-157)

