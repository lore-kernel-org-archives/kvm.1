Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798597941;
	b=nTN22/e7N/tZPO7d5S+SEnEHL5P524tz9crXzq6qC5Zsn5PYfNPl3baW0WUcdFLvgDSK
	 nRtlLPzAbpm5RkdQ4ocsZdah1U1c5ju3w2vTk+ghQpqvUTTndoWToBI2XD3wmieh2TZsb
	 gxDt2xHSTivsZuLeR2yPuuSHickTr49J0xcg8Yq6rE7VgA+uCuUTuz2hwLcJBbP6DDbrs
	 f/yRBCRkSfe5YpONo32h8YnSyXOCuik3mhw2B9WA3Mc48W7raVYn8lBQ3MczsNNwsKD+I
	 yrTF4JKRFE2YKIAUORXf+5Tjn+iYvQPQuxAqr8HyLS8Jonxv6J2tTP+35l8CZZ2mA7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798597941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=e3wkGQtXKGz3MCmwqedgieNjsg3MvfFXiv2a3GhAl44=;
	b=kFD3yj07tG9Z/gw5ccVWSZ+KMtr2q++IHoBLgkHyy3nZDQHQrzq1/L9RMiN/i++MZ8DK
	 qu4QLlMVISn6IsqZejU1xHqpqNf9rj9kO+dMuhTiuycwtA063ZrI3Y6EUzlgCMyC3b/E0
	 4YgMcGZvTj1Vun3w2+yJ6VYQ3XjzMxI3We9sQakgA4YzH3XhhAPQuhkzh7XgXoWDH7iYh
	 wsXmp07pYMjIvgN9YCruPAUqHcvJDQt20uGxCXzktayEXr0jh+bTHBRpKSjd3t1vVRG9W
	 fzBffVvlit9644P1KbN8GI2j+qDvm/McKn1xi8YxXOiMX2BRykP2fTqpbQCD9B/7HgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4LfQirK;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1396E606A31F
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 02:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1396E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4LfQirK
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so3304392b3a.3
        for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 18:32:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798597940; x=1799202740; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e3wkGQtXKGz3MCmwqedgieNjsg3MvfFXiv2a3GhAl44=;
        b=h4LfQirKMIK0+yF5mUyNCHp0AQi1Roxf3wB8dgvj89vVPXJ3vSKl/i7z1FWqcdoscw
         VQBDkgmb/3v2FIiULl7BZTrVtdOm69qmhftSFEV9C8dWCAqIcOjiFAC+3M8wjSxTe1Hs
         fjHoZq14fdyYhbfAvW9QBBvc12fv62BN9947DlUco097KlFEPa9/Rj42V8HUSmnd74PR
         hVIdfq4SOyC6bQK8+gKi8yk+XexJYIXAIV0ZmWULyUd6Gy2klazj72S5jZVmwB6gFJeT
         00mnQb+g0wuMtpQbudi8Ns2Ik1MVyP6N7JgT1sasuZxaB1Qr1zq49tNcxnudtM9KgrqR
         d9GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798597940; x=1799202740;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e3wkGQtXKGz3MCmwqedgieNjsg3MvfFXiv2a3GhAl44=;
        b=Y5jn4laoL1p17TM65ByS3LL8SE49RCXJKYtU0jnM+2RnZMSsJNYmcX3NUCHE+EbPEa
         i0saV52MYlfDha21nq0fngiQzLUqriRUn61I0Nlqx6YkN6s3ex0PvsIV4U1Z/BocPkxj
         EcR9INn26Qwg8IdCJqKNNlJ0KwZ2ML8fRhOe4likrF56Yc8OaS66coFSTE4ADt3/fsSD
         HXgcEoyqZEF+y0dc6SE6yBD0fmNca/eWomcNY6J2D5oNOCcc6N/r9yaMqViyRXT5yzJV
         P5yKqBWPflq+tlnmtWk6uUT71ZzcLOVOJjH98Dly9tX7gDzo+agFT2wm5YVsje+g6mlW
         6jhA==
X-Forwarded-Encrypted: i=1; AL+hErGA/MWwCe8Y/GbUGv7etAmKwOAHevcDh9+VP3CgifEwYp64UYvRd6tD224rN2o2D/A0gDU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGA5gH+6v5lucvNdvdJhGyQshS4B3MRKr+/JigYH8Kz0ej91Oar
	JVYFzlbqKRnvTSjFV1q4foNCGN3iSmTrCn8PNJmMJlIwR33DCjIcbcnX
X-Gm-Gg: AZFdTZf9ShBFFenld/o4SLCut8qDDqbLzH47YGAKANpBCcg/9FLttbDk/AZEfm9REki
	RhSKckvPRYVGfgiZTU6Sv3tXD7v3Ev0dOTqLzisoC8pDcyPnB5HwV59o0WmnpCPZjjieJJso6j1
	Jgm/rHsH47M/SqhQxCtWtp+yfCBd2Z1X10ntdRxYUgtFLtOUxTRY7PZH1fi7CaPsAR2gseo0HAL
	VCmKAyrwHGSP52btTbmtlkOoIosBkx2yv0P4EglLVeujOIAt2/s4BY3LtA6PmNYlzU6cp+Rxk0N
	4kk3I3hTZSQCIiebW/PaxXReFJIpSaU//28q/Xn2OIbLqez2BhbL2QZIBrFHBmvWwEIrs/SnIgR
	3qaxzoXsYI5Z/Zo7qPVqKLmIxObiMJM+oVf5Ygd8xDTzHat+NGAaPwFLukRwzAl0HSewNr2NkaK
	TfDPKYPv623AkXzevE6E6OiiDRtGPFraBpZEo/h/zoGPLFf4flSUjCIo4QtD+c0JX0M1MbSo5IN
	WtdbfuUG7oNSWo/PGZkDqcJE+O29rn9yA7xNswC1nHVqPFxnopoyx9MMUrPjdk08GnY05S0AkpM
	BBHzqoEBI3BBv/5s8bzW5e9sObNoOJZZXJpB58Oq6HVBidRdkh44KmcvXMvz/cJaXolim01sQ3Y
	YTqriur6NJomM
X-Received: by 2002:a17:90b:3c83:b0:3b9:730d:678c with SMTP id 98e67ed59e1d1-3bbbb42112dmr15727786a91.20.1798597940288;
        Tue, 29 Dec 2026 18:32:20 -0800 (PST)
Received: from [192.168.1.100] ([175.152.159.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm49021562a91.5.2026.12.29.18.32.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:32:20 -0800 (PST)
From: koazy <koazy271@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, mjt@tls.msk.ru, pbonzini@redhat.com, mtosatti@redhat.com, zhao1.liu@intel.com, kvm@vger.kernel.org
Subject: [RFC PATCH stable-10.0] hide unsupported CET features
Date: Wed, 30 Dec 2026 10:27:32 +0800
Message-ID: <179859765290.16416.14577085476427611956@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

With -cpu host,migratable=off, stock v10.0.16 exposed SHSTK
(CPUID.7.0:ECX[7]) and XSAVES, but did not enumerate CET_USER.
CPUID.0xD.1:ECX[11] was clear and CPUID.0xD.11:EAX was zero.

The proposed fix does not add CET state support. In
kvm_arch_get_supported_cpuid() it masks off the SHSTK and IBT bits
for CPUID leaf 7 subleaf 0.

This deliberately disables guest CET protection (both SHSTK and
IBT). It avoids new migration state, but still changes guest-visible
CPU features, which may itself affect migration between hosts or
versions.

Verification so far is limited to build and synthetic checks.
The patched QEMU 10.0.17 builds for x86_64 KVM, all 42 existing
cases in test-x86-cpuid-compat passed, and a 5,276-vector CPUID
check confirms that only the SHSTK and IBT bits change.

AI-used-for: code
Signed-off-by: koazy <koazy271@gmail.com>
---
 target/i386/cpu.h     | 4 ++++
 target/i386/kvm/kvm.c | 6 ++++++
 2 files changed, 10 insertions(+)

diff --git a/target/i386/cpu.h b/target/i386/cpu.h
index d5484f0..a884ee7 100644
--- a/target/i386/cpu.h
+++ b/target/i386/cpu.h
@@ -887,6 +887,8 @@ uint64_t x86_cpu_get_supported_feature_word(X86CPU *cpu, FeatureWord w);
 #define CPUID_7_0_ECX_WAITPKG           (1U << 5)
 /* Additional AVX-512 Vector Byte Manipulation Instruction */
 #define CPUID_7_0_ECX_AVX512_VBMI2      (1U << 6)
+/* CET shadow stack */
+#define CPUID_7_0_ECX_CET_SHSTK         (1U << 7)
 /* Galois Field New Instructions */
 #define CPUID_7_0_ECX_GFNI              (1U << 8)
 /* Vector AES Instructions */
@@ -930,6 +932,8 @@ uint64_t x86_cpu_get_supported_feature_word(X86CPU *cpu, FeatureWord w);
 #define CPUID_7_0_EDX_TSX_LDTRK         (1U << 16)
 /* Architectural LBRs */
 #define CPUID_7_0_EDX_ARCH_LBR          (1U << 19)
+/* CET indirect branch tracking */
+#define CPUID_7_0_EDX_CET_IBT           (1U << 20)
 /* AMX_BF16 instruction */
 #define CPUID_7_0_EDX_AMX_BF16          (1U << 22)
 /* AVX512_FP16 instruction */
diff --git a/target/i386/kvm/kvm.c b/target/i386/kvm/kvm.c
index 3896b12..7ebd9d8 100644
--- a/target/i386/kvm/kvm.c
+++ b/target/i386/kvm/kvm.c
@@ -490,12 +490,18 @@ uint32_t kvm_arch_get_supported_cpuid(KVMState *s, uint32_t function,
         if (host_tsx_broken()) {
             ret &= ~(CPUID_7_0_EBX_RTM | CPUID_7_0_EBX_HLE);
         }
+    } else if (function == 7 && index == 0 && reg == R_ECX) {
+        /* QEMU lacks the CET state needed for shadow stacks. */
+        ret &= ~CPUID_7_0_ECX_CET_SHSTK;
     } else if (function == 7 && index == 0 && reg == R_EDX) {
         /* Not new instructions, just an optimization.  */
         uint32_t edx;
         host_cpuid(7, 0, &unused, &unused, &unused, &edx);
         ret |= edx & CPUID_7_0_EDX_FSRM;
 
+        /* IBT also requires the CET control registers. */
+        ret &= ~CPUID_7_0_EDX_CET_IBT;
+
         /*
          * Linux v4.17-v4.20 incorrectly return ARCH_CAPABILITIES on SVM hosts.
          * We can detect the bug by checking if MSR_IA32_ARCH_CAPABILITIES is
-- 
2.52.0.windows.1

