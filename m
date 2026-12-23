Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000720;
	b=AHgApgPoPGElN6/IAM9Z6qKG7QhZ7KJJ8cIttc9g8FZ5MITzxvF3Z+HgoVSutl/sP8CD
	 ib2gR9rPEAQkpDWIMDw3OwRfOnIynETvxxuZaG2v3KTtd4igIk2XXsJHdoVDSw+ym58O7
	 Ml/jVgk2rpGa0VNLs12x9keRnCJFUdnZsAOMvLcMkxDj9KsKVn6v4UKE9SpLLRdzu3b1K
	 8JX5zqNLdPENHmQ+D+dDBwBZdH1VbtsYLw4pSIJFvlqNrMUKJZo+VfXylxbnqFUw07Dwo
	 TReYP4DN+Ug4HwC7ijnYDvsQNYihlwFnlgrYSVnY4JQUR3IB13GHxTvhJLdnrXNpkMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=pLo55iB9pzmnvXP467zwit5X4/KKN7/E33QRsnt6/j8=;
	b=Cnf0OQ0jwbJAGqdAyj4uo+PHs/e2meruXcW6afUULQ/iRrzGWNgi57DU5Yg8Ny6V13Lh
	 QNiZVFhQjBPoq8wgEO9fQdJtL/lNyUBlSq4V4J2a3HuRgC5SvC8yv8mkEr9EKtcVnVK3x
	 bUN/+YrCCnqdpsIm8aINgVtSWvGErsEEVMjtACVr1vZY0sT8cB713zxpUA/ybLqxL4bNO
	 eMQRTj6LRVMfLZu0fmud3PhKpMkjbWfnMSB4lokst+WGXbnvwL5bVaSYzdNmtAYxyYY5/
	 oltsMf26z+hva59Y1OBNJje9rv5JS3oNyHNiySYq5oItEnn2Lt9ysufEAQK1Y+7uFyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dingelish.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="N5/iyxxE";
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A1C606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 04:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11A1C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dingelish.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N5/iyxxE
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aa7b42477so2367072eec.1
        for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 20:38:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798000719; x=1798605519; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pLo55iB9pzmnvXP467zwit5X4/KKN7/E33QRsnt6/j8=;
        b=N5/iyxxEqx7fzXfvFLyGPlp3ieLgATWTLEvPMn3ofLtYhtRgrBMEvwLL855ZlguKaL
         zOAAn5rRByTVlgOX/PqruiZfKTb0kQsVSwE36L3EgOBuVeDynibnk3uvBSnJ/v8JH40u
         /Tkq5Jracjtm0PrIgj0TQkkvh0qa6wH40oO0569rkHmt79FtdmabrK+1zImQ3M6LIRwx
         4+vu1yo0qJ4NTcVAJCe1GyCM6T05KZdXA9HuREL0aC5ISGZfHIZU2TRWnPZ9NOVEr8pf
         Qoh8/AlTuKS5LU4E2dPUpMOi1FKPn9BwoEnEZF8o8CTbJ8+GDuhEZWiJSPzsoqZb+hvP
         y6kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798000719; x=1798605519;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pLo55iB9pzmnvXP467zwit5X4/KKN7/E33QRsnt6/j8=;
        b=GGBnTG38EyuYUpDeG06eLj/xm8PLiRwVJQgyvz0G64HtAPoUUzSPgWHs/wF3IWfJXg
         ZscSWQ3iwOUhmsrfBSLIwUuCUJl6E63OnslZ6C1Dsb+CaAAPfwAvlUFvPPaA7bFTcizF
         rw4yh24ynq1+wH2rpMspZyfZbg3jLk6NZiBUvwODMYqH2DKU/RUh8b306g5pwemdxrzU
         mP1RGC8ufhlnJBex6MasvRieN+mQsSoclkehticFXQGqu6rDIi/wa4xJXY3FDS03n3Z3
         ui7fVTjI4fcip+0DAA14itSjF0Mc75RvQ5ZFAEk/ksi0UCWv538d4QGs5opF4MaHNi61
         3pVg==
X-Gm-Message-State: AB4q+uE5RhYCyLv5H5bFy6aPfLvOOOyBtt0qxmuaZKI3GkSXZa+gGCVi
	et4pa74FeeQDNykgKij4FszRIpTb+TL7N3mUdymTTZHOgG+M7z2DuGiFwdYg+QGrC0DBnfN8S36
	SQQ0Ywe2pDGH5f1pirw==
X-Received: from dycpw7.prod.google.com ([2002:a05:7300:de47:b0:38a:b636:f79f])
 (user=dingelish job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:5f07:b0:36f:202c:48 with SMTP id 5a478bee46e88-38b278d05d0mr5582827eec.14.1798000718677;
 Tue, 22 Dec 2026 20:38:38 -0800 (PST)
Date: Tue, 22 Dec 2026 20:38:25 -0800
In-Reply-To: <20261223043827.2150645-1-dingelish@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261223043827.2150645-1-dingelish@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223043827.2150645-3-dingelish@google.com>
Subject: [PATCH 2/4] i386/cgs: Add usable_phys_bits() and use it in microvm
From: Yu Ding <dingelish@google.com>
To: qemu-devel@nongnu.org
Cc: kvm@vger.kernel.org, Paolo Bonzini <pbonzini@redhat.com>, Sergio Lopez <slp@redhat.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Richard Henderson <richard.henderson@linaro.org>, Marcelo Tosatti <mtosatti@redhat.com>, 
	Zhao Liu <zhao1.liu@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Michael Roth <michael.roth@amd.com>, 
	Yu Ding <dingelish@google.com>, qemu-stable@nongnu.org
Content-Type: text/plain; charset="UTF-8"

On x86 confidential guests some high guest physical address bits are
attributes rather than address bits: the shared bit on Intel TDX and the
C-bit on AMD SEV, SEV-ES and SEV-SNP. AMD SEV additionally reduces the
guest physical address width by reduced-phys-bits.

microvm places its GPEX 64-bit PCIe MMIO window in the topmost 25% of
[0, 1 << phys_bits), so on such guests every address in the window has
an attribute bit set or exceeds the usable address width, and the guest
cannot reach the 64-bit BARs assigned from it.

Add an optional usable_phys_bits() callback to X86ConfidentialGuestClass
and clamp the address width that microvm uses for the 64-bit PCIe MMIO
window to it. Non-confidential guests, and confidential guest types that
do not implement the callback, are unaffected. The TDX and SEV
implementations follow in separate patches.

Cc: qemu-stable@nongnu.org
Signed-off-by: Yu Ding <dingelish@google.com>
---
 hw/i386/microvm.c                | 16 +++++++++++++++-
 target/i386/confidential-guest.h | 23 +++++++++++++++++++++++
 2 files changed, 38 insertions(+), 1 deletion(-)

diff --git a/hw/i386/microvm.c b/hw/i386/microvm.c
index 21a1e5e78a..ef7360f9d0 100644
--- a/hw/i386/microvm.c
+++ b/hw/i386/microvm.c
@@ -36,6 +36,7 @@
 #include "hw/i386/microvm.h"
 #include "hw/i386/x86.h"
 #include "target/i386/cpu.h"
+#include "target/i386/confidential-guest.h"
 #include "hw/intc/i8259.h"
 #include "hw/timer/i8254.h"
 #include "hw/rtc/mc146818rtc.h"
@@ -230,9 +231,22 @@ static void microvm_devices_init(MicrovmMachineState *mms)
     if (x86_machine_is_acpi_enabled(x86ms) && mms->pcie == ON_OFF_AUTO_ON) {
         /* use topmost 25% of the address space available */
         X86CPU *cpu = X86_CPU(first_cpu);
+        X86ConfidentialGuest *cg = (X86ConfidentialGuest *)
+            object_dynamic_cast(OBJECT(MACHINE(mms)->cgs),
+                                TYPE_X86_CONFIDENTIAL_GUEST);
         uint32_t phys_bits = cpu->guest_phys_bits ?
                              cpu->guest_phys_bits : cpu->phys_bits;
-        hwaddr phys_size = (hwaddr)1 << phys_bits;
+        hwaddr phys_size;
+
+        if (cg) {
+            uint32_t cg_bits =
+                x86_confidential_guest_usable_phys_bits(cg, first_cpu);
+
+            if (cg_bits) {
+                phys_bits = MIN(phys_bits, cg_bits);
+            }
+        }
+        phys_size = (hwaddr)1 << phys_bits;
         if (phys_size > 0x1000000ll) {
             mms->gpex.mmio64.size = phys_size / 4;
             mms->gpex.mmio64.base = phys_size - mms->gpex.mmio64.size;
diff --git a/target/i386/confidential-guest.h b/target/i386/confidential-guest.h
index 48b88dbd31..04d44b337c 100644
--- a/target/i386/confidential-guest.h
+++ b/target/i386/confidential-guest.h
@@ -43,6 +43,7 @@ struct X86ConfidentialGuestClass {
     uint32_t (*adjust_cpuid_features)(X86ConfidentialGuest *cg, uint32_t feature,
                                       uint32_t index, int reg, uint32_t value);
     int (*check_features)(X86ConfidentialGuest *cg, CPUState *cs);
+    uint32_t (*usable_phys_bits)(X86ConfidentialGuest *cg, CPUState *cs);
 };
 
 /**
@@ -104,4 +105,26 @@ static inline int x86_confidential_guest_check_features(X86ConfidentialGuest *cg
     return 0;
 }
 
+/**
+ * x86_confidential_guest_usable_phys_bits:
+ *
+ * Returns the number of low guest physical address bits that a confidential
+ * guest can use to address memory and MMIO, excluding bits that the
+ * architecture uses as page attributes (such as the Intel TDX shared bit or
+ * the AMD SEV C-bit) or that are otherwise unavailable to the guest (such as
+ * the AMD SEV reduced physical address bits).  Returns 0 if no restriction
+ * beyond the CPU physical address width applies.
+ */
+static inline uint32_t
+x86_confidential_guest_usable_phys_bits(X86ConfidentialGuest *cg, CPUState *cs)
+{
+    X86ConfidentialGuestClass *klass = X86_CONFIDENTIAL_GUEST_GET_CLASS(cg);
+
+    if (klass->usable_phys_bits) {
+        return klass->usable_phys_bits(cg, cs);
+    }
+
+    return 0;
+}
+
 #endif
-- 
2.98.0.rc2.307.g244b56dba8-goog

