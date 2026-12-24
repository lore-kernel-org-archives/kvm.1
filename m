Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108118;
	b=sRET+Tu6jGI5gIl0//xhSCOxvy8qF8IUnT4qBDFyAyuO6DXg6WLZn9SHeSinx4Lj/MYV
	 tSmVq3iWvtavYfEOOJC+olH+gDpbFY7RpJiBpv/RCiII/e7T8cKLyygnxOy2DNtmPb5Ld
	 GmAYhtuQdZe6bAi41vBUQ8TET9+iR5uI7MC8MTQFCC1VU4HPe5eGxwwq5uifHQP8aASXf
	 6zA/xOBibi55FU1KCbS/TsmssdvopYFyUET3zdsMtII0AXEqV7ye7/L820Hznu/KJSfGE
	 dTeJWshJu4gVGkPq6+DJTZ2u7lz/e9VyW/HB5n8iCgAc4+XA0rL02AQiMqe6QP2QmDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hUQnbGLOJ+/vX96+0CaXPq6qw7vqVe0c5BK8FHyKWto=;
	b=EbszrUKNbncdrn837f0vj+XUE9+3YkfS5hN7GUhfJoiBkuLVvTO5YM7RGk5NDecTAlfY
	 o9D6C92gLwLeo8/1lt/WwmO/xE+r7HvvRHvA2OMmVKEs7mXqu795inMWrLyeqwsUBLOmf
	 uxf/rqlWnvCFWlYzeONQ3hVCnUO+1TTsTqjsH3gtJKxZuqbcRxMb4yuNFGGnMU8EZJV1x
	 SEccftn2AgMcWpdTe1HOozkYVoGH7xK7CJTmqg/ikBsPAlFCR+aAK1DuGzFsewnYYdUen
	 VekxYtY+3+VspV83BUtThg5CFLexiHnfb73RR4606AiYoxSY2SL4w3BtEAAYWgDrG+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0CfcYCgp;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A92E8606A6AE
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 10:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A92E8606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0CfcYCgp
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a3a7cb097so5282582eec.0
        for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 02:28:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798108117; x=1798712917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hUQnbGLOJ+/vX96+0CaXPq6qw7vqVe0c5BK8FHyKWto=;
        b=0CfcYCgpvpgcCIrIrAok74yOZHUa60HEF1GFrJncZilPHnFpVlG0rSYqZKbI9u4YDn
         XTrKspIhqioZew72b2X8N7b+fAEuQex9oomoLRxEwEah8//Dzq2zoBYyk9+z1pJ9jEaY
         tFcTLlOfyWkyRGpmpkIBBm1OIkFDsm8sKaR8tdCsFs+SjmNyNeb6sXobIV13AIXxzaMW
         60j2R+CCEya5Oa2aJYpo+DoRq17S5gKvZxQdl03k/IBpv6M031OoS8YbfyD9v9lzzNLS
         YNJ2nlrEHW7Ywb7joea3qiBHJ7FaeDIX3UqwQJaDPEFOtjvosEiF2mO5jgzUaeItmzjv
         FK6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108117; x=1798712917;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hUQnbGLOJ+/vX96+0CaXPq6qw7vqVe0c5BK8FHyKWto=;
        b=JWbiZSQjG+qzAUvrv2l19azz8WKVLd7ysmZUJNyT9ldVNIjDTFCQMO66Ep3mGJYYJY
         dRKZHBAPCtZqCzUrWKnBjFLdYcAvinKdIQe12dcndl7/dY2SZK1qYbqb567s+yx36cjw
         DxBsV+mwe7S+5xJtkp4bgwCP7+LrGAPYATzmgdfvOICqeRIm+8ySP3oGDE+cRk86GrII
         VsnjwiS8hydpW41HMa6nPaXiQoL5hKKOaHGx1Vw9fWZTrYcHTFcSMgz/EdVZyNiMkBSh
         khHhzdbgrgr3aoLmibqY83AZs0mtgcXSk1f/Fh5zAUeFeZojH2c4h9LUygggnafPqWjT
         z9EA==
X-Forwarded-Encrypted: i=1; AL+hErHc6VHGOXN5bK52PnV3lr6mTQbnDl5DQZIRl5RtJYiC+nxjtKoB2V25dbaY4rmdt3Vlf6I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOTx018t/c89rcz5wRQrfw/4k8e/bZVRhX1cA0+Xs5sAtHe7ny
	q+wZvQ4fIhaEpfEdVjJNk7NVVYdKEPEOCR6jrE/YB6SiyQcZhhx6rdzE
X-Gm-Gg: AZFdTZfMSv4UDbVw3RVsuERTeVG2E/sGIRk6p3ZujqJ1hB4XoiSDgUq3ML+ve+YQYPR
	eAlUgQgsdMXr9QwWZ+FLOu916cABMfGa9hJZbIcyfdz2+w4fDGExVoeZ8MSm7giQCwjDn3k+8fH
	IDdk1KXau3gHTG9fh2qYJYJHQ7wpnuM1obyNhe63YyC6WplnoMPLeMEM7Ji9qknPEx9PII4lIz+
	7bPk71CrMFkc2rAwXnpr2ok1HHr1raAqIravcKCU8P3CIX35Ea5V/EuuropqFxOEOlGMF6YuKBe
	5B+yJUry6IdT341HPEW9HnyYWYb01dRC3MBR56xDObwAJ5J9x1JmQAk2IV1fhBY6l+6PTMU97yc
	NqpThHD9YLOh6/3g21CNJjQOUp3iSYFkMvJj3BTyj2Gu8tzM1hfJSSjxcqAhKOtxD9phor26fYq
	XkMwATpbvAZt01JaewLZ+P8PO538HD1nm2Oi9lDF18pcCHMrEg+10mVUjV+9BbXPwskXuc1JpRH
	oAlJPOzeAV30csQLZT6mppECLO2MHVCyDm9z7vyWN72VfK1gkADgWCGqqgSI3MDdocWtZqwvXmZ
	4wscJbus+exhY9GGtoWXOtO654QUntms9cvo+zqisdueNkxar9a8mJtieVGUOxVm54dBU3zjAsE
	lilZvkWGVzkSxZ1IzWQNhxD8+Nfu9Guhl0ndjDxqXqcmL23NkBWZ/cC4XY4GIPg==
X-Received: by 2002:a05:7300:1158:10b0:38d:2282:5d9b with SMTP id 5a478bee46e88-38d22825e5bmr1047344eec.20.1798108116673;
        Thu, 24 Dec 2026 02:28:36 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm16305497eec.16.2026.12.24.02.28.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:28:36 -0800 (PST)
From: Kyungjae Lee <holyting07@gmail.com>
To: anup@brainfault.org,
	atish.patra@linux.dev
Cc: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] RISC-V: KVM: Disable vector instructions when userspace disables V
Date: Thu, 24 Dec 2026 19:28:19 +0900
Message-ID: <20261224102819.4149585-1-holyting07@gmail.com>
X-Mailer: git-send-email 2.43.0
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

KVM resets the FP state of the vCPU when userspace changes its ISA, but
not the vector state.  If userspace disables V, sstatus.VS stays enabled
and the guest can still use vector instructions.  But KVM doesn't load the
vector registers of a vCPU without V, so the guest sees what the host left
in them.

Set sstatus.VS according to the new ISA too.  Do it in a new function that
kvm_riscv_vcpu_vector_reset() also uses, because the vector registers must
keep the values that userspace may have set before.

An AI assistant was used to find the bug and to write the fix.

Fixes: 0f4b82579716 ("riscv: KVM: Add vector lazy save/restore support")
Cc: stable@vger.kernel.org
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---
Tested under QEMU: vector instructions now trap in a guest without V, and
vector registers set by userspace survive the change of another extension.
The get-reg-list selftest passes.  Stable kernels need a small backport.

I'll send a reproducer to the maintainers privately.

 arch/riscv/include/asm/kvm_vcpu_vector.h |  5 +++++
 arch/riscv/kvm/vcpu_onereg.c             |  2 ++
 arch/riscv/kvm/vcpu_vector.c             | 19 ++++++++++++++-----
 3 files changed, 21 insertions(+), 5 deletions(-)

diff --git a/arch/riscv/include/asm/kvm_vcpu_vector.h b/arch/riscv/include/asm/kvm_vcpu_vector.h
index 50d4789b9c..ca165a9c3d 100644
--- a/arch/riscv/include/asm/kvm_vcpu_vector.h
+++ b/arch/riscv/include/asm/kvm_vcpu_vector.h
@@ -26,6 +26,7 @@ static __always_inline void __kvm_riscv_vector_restore(struct kvm_cpu_context *c
 	__riscv_v_vstate_restore(&context->vector, context->vector.datap);
 }
 
+void kvm_riscv_vcpu_vector_update_vs(struct kvm_vcpu *vcpu);
 void kvm_riscv_vcpu_vector_reset(struct kvm_vcpu *vcpu);
 void kvm_riscv_vcpu_guest_vector_save(struct kvm_cpu_context *cntx,
 				      unsigned long *isa);
@@ -59,6 +60,10 @@ static __always_inline void __kvm_riscv_vector_restore(struct kvm_cpu_context *c
 {
 }
 
+static inline void kvm_riscv_vcpu_vector_update_vs(struct kvm_vcpu *vcpu)
+{
+}
+
 static inline void kvm_riscv_vcpu_vector_reset(struct kvm_vcpu *vcpu)
 {
 }
diff --git a/arch/riscv/kvm/vcpu_onereg.c b/arch/riscv/kvm/vcpu_onereg.c
index f16e25098a..d159d17dcd 100644
--- a/arch/riscv/kvm/vcpu_onereg.c
+++ b/arch/riscv/kvm/vcpu_onereg.c
@@ -133,6 +133,7 @@ static int kvm_riscv_vcpu_set_reg_config(struct kvm_vcpu *vcpu,
 				  (reg_val & KVM_RISCV_BASE_ISA_MASK);
 			vcpu->arch.isa[0] = reg_val;
 			kvm_riscv_vcpu_fp_reset(vcpu);
+			kvm_riscv_vcpu_vector_update_vs(vcpu);
 		} else {
 			return -EBUSY;
 		}
@@ -515,6 +516,7 @@ static int riscv_vcpu_set_isa_ext_single(struct kvm_vcpu *vcpu,
 		else
 			return -EINVAL;
 		kvm_riscv_vcpu_fp_reset(vcpu);
+		kvm_riscv_vcpu_vector_update_vs(vcpu);
 	} else {
 		return -EBUSY;
 	}
diff --git a/arch/riscv/kvm/vcpu_vector.c b/arch/riscv/kvm/vcpu_vector.c
index fefc2857f7..dba19c94df 100644
--- a/arch/riscv/kvm/vcpu_vector.c
+++ b/arch/riscv/kvm/vcpu_vector.c
@@ -18,22 +18,31 @@
 #include <asm/vector.h>
 
 #ifdef CONFIG_RISCV_ISA_V
-void kvm_riscv_vcpu_vector_reset(struct kvm_vcpu *vcpu)
+/* Enable or disable the vector unit of the guest according to its ISA */
+void kvm_riscv_vcpu_vector_update_vs(struct kvm_vcpu *vcpu)
 {
-	unsigned long *isa = vcpu->arch.isa;
 	struct kvm_cpu_context *cntx = &vcpu->arch.guest_context;
 
 	cntx->sstatus &= ~SR_VS;
+	if (riscv_isa_extension_available(vcpu->arch.isa, V))
+		cntx->sstatus |= SR_VS_INITIAL;
+	else
+		cntx->sstatus |= SR_VS_OFF;
+}
+
+void kvm_riscv_vcpu_vector_reset(struct kvm_vcpu *vcpu)
+{
+	unsigned long *isa = vcpu->arch.isa;
+	struct kvm_cpu_context *cntx = &vcpu->arch.guest_context;
 
 	cntx->vector.vlenb = riscv_v_vsize / 32;
 
 	if (riscv_isa_extension_available(isa, V)) {
-		cntx->sstatus |= SR_VS_INITIAL;
 		WARN_ON(!cntx->vector.datap);
 		memset(cntx->vector.datap, 0, riscv_v_vsize);
-	} else {
-		cntx->sstatus |= SR_VS_OFF;
 	}
+
+	kvm_riscv_vcpu_vector_update_vs(vcpu);
 }
 
 static void kvm_riscv_vcpu_vector_clean(struct kvm_cpu_context *cntx)

base-commit: 113be58dcf981c1f50232eb808b242d2bd96bc50
-- 
2.43.0

