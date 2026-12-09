Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847395;
	b=Gh4QbsiNe/gF/81ZhSkxy9xwZGPjfz3QDaZmmubgcjRbI1SgjuOrNxylb1KUjVvoI1Fv
	 6b67KUaFPhiujbtiAkqZR1cof+HKPcbn5yd8pqEsaEKuUBjLZq1lSU6dWWklbZASg8A33
	 hlMg3xFCmoYa+N5syszmGsuYaAOHmFLJjHzl90xJwP+EAN8fq5SveN4D7dUJrHJ2vkf3e
	 enuLTQX2ygzvw5WlNTYn4XicbsoEAib75GAE7Pyo18hYg0sqWRvfAgjFoPGilltOKJfKh
	 Mtf/mIGH+Tmf4xB2MH1xWAeEIgM41gbPkADrOZUS2i2P+eiZnopzCA57Le7C3fzBzFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=APq0rgpfgD0cfK5j1kfRyGHVlYdjJtePZaGLkcs8ieg=;
	b=vTVRFBA4C/mOPVczj5MfBq4AAJRfmzYCUErnpIIDxnam6bsEslLTzhr2yqjN4W4teQbv
	 Zi6QqAKbqMv1VsK29V+VdkxAXvFcSHzP04Ejef/qiQ4af6eEoRZ0PWy6iB8zgFLh2m10E
	 K8DsllOTje/lmNjQo8vKZSr+trzjnw7XgnJSaMGX4em7Y8dSvJFCztiw0x/hmkqtijIc3
	 lX10mt2ku1hEfvfFqTDGr8pd+CSpON74/JNeZkI8oEWLV/bxJR1Knt1POJnw8U8cav6ZG
	 Yu2AAQBJ2duSFa98F3GE8D8bvrTxl6BPEwJ5ptXCo6K2NBX+qGPfFTecs1VKxfkgGag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mssydz0X;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11FCB606A329
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11FCB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mssydz0X
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f11330e550so9096435ad.0
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 12:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796847394; x=1797452194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=APq0rgpfgD0cfK5j1kfRyGHVlYdjJtePZaGLkcs8ieg=;
        b=mssydz0XF1gt7mkL+Zu+V8CJMu0PSiaI6kSNqlcURJb/FVYkxOAvMc7rmaiGjf8BIG
         EnUP3EGy+Rs5SJ59eehz530YqrgU1RUDMOieQ2oiFLYUzzfcmm1qRSczMFgLOoerB2RN
         PfYqYToq132UjY1N2JIF2x3KWh6O2c82a9Csz54PLHILZPEaEQ+dsQb1srU1Zc5YnTK8
         1nqDHKaaQBeQalwMERQqiLC65efCRNQFYenMThtC5sj4nogNtEYZaYt3DnGmutcgwuwa
         1ExEz0+26kNXVrl3SjdFnktGW8P/QCCTdypCb3EHIyrQikhBLwtdyGEV5SHINt08DtV2
         STsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847394; x=1797452194;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=APq0rgpfgD0cfK5j1kfRyGHVlYdjJtePZaGLkcs8ieg=;
        b=OuoZBdK6HxvuGhqSw1cqq8dupQFyOXUQjlkXeNps/Jh0vqcaOAkro0enZj6LVwopBt
         s1nhmBLNJMyxvKaiDWqE1Dhu+LN7N8fmtyJjPPHThwYntZuk7nMET3CNYauroo8hMSS0
         npSRBly/vlxIGRFGGEFK4LLUARB0aoc4k+DcqCWXh1Hy0KHB81z3ziGgO2VJfpykwOm6
         V2teFM2twmp/AlyuFwq5EYUOTI6ZUv1x99y57J+0BsPo3XrHB3r85cw6evIK2DuN0VLi
         wttLQnHPjZ/A6hWZ+Zh8qAQnLMiTdFkO90skwhujnDbHkIh8qgdXGUYxQeBlznI75boq
         zMRA==
X-Forwarded-Encrypted: i=1; AL+hErEDCS457tYfA1v5Z86eQRgU/mt8pyKlWRhtDOaQqukxtIW2MLmwXcpFVED4U2gWofvHtFg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHibAOW6b8svLLuhC/ajer9eK5L36dE1yi/Rv/p+9OHAeRmsBbq
	TXcl8SJf8KYLbnV7IMvq+0Rb3JGWu/qJ6sgF6fLzx/t/N8Al6mU03nkRFSEjQJBSVsQ=
X-Gm-Gg: AZFdTZcbduVVt248+XWZOtETZrnj0eBQR50jVH13iKHClaLu0Di8NmI/n0WJmuFtXXY
	gHkKqW756zDnM6Cr7bRaFDmDgkTs5fABNdwybA/7dWpiW3WnTIQ2j4MLue+h1P+58J+/IZ1GxuG
	ALYGiNiIxSMw+6JRSDUgVXHrHzKIxV53lsuvS7jJ56NEDZ+XsTS8FJDilZcPEK59rQXNf2AEvzk
	JMBoC65rRWKG/q/GtQQG5MF2kv5uaIQvrAN6WXSHesCTe8UhLQscPwlqJteBs8o6GXrSf+cLFpy
	a6+EP0QE0zS8RaeZi5VRN12+VrPD+umh6LIadWjE3Q+o/+PFF1sfzrEsYyA1XsP6HaBm/PLaxbd
	uHHWixBdG1PtxR0fU90LZnSGzikWiUYyMmFQlU8NhucAN01+XQQBk/afpOMlozDLBaPNHkmHgGy
	3mTEGxQ31KtOswYAK1Z6KIIX3ZmwdOFzYwTHks6Qm8HDZFJ8KJ+3Ctfih3nUHmWp5VAh7qVud06
	eQJjQ64tus1A99npw8qdkU006ZOf43PaZTG7westMcKO0RWuoxZjkCMMNA0vQVhEGTZc6U2I7fk
	mIMDogcCsdyisEV6VX1HUIMi7W93hkzfsh8fFnuwn9O5RTFaUXlkW8c=
X-Received: by 2002:a17:903:144b:b0:2ed:948:b68 with SMTP id d9443c01a7336-2f42c421e84mr38528135ad.9.1796847394274;
        Wed, 09 Dec 2026 12:16:34 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:16:33 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com,
	kchamart@redhat.com,
	pierrick.bouvier@oss.qualcomm.com,
	peter.maydell@linaro.org,
	mst@redhat.com,
	cohuck@redhat.com,
	pbonzini@redhat.com,
	eblake@redhat.com,
	armbru@redhat.com,
	enju.kohei@fujitsu.com,
	lorenzo.pieralisi@linaro.org,
	gshan@redhat.com,
	michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 03/24] target/arm/kvm-rme: Add mechanic to initialize realms
Date: Wed,  9 Dec 2026 14:16:06 -0600
Message-ID: <20261209201627.358877-4-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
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

Initialise an @rme_guest object and install a handler to get notified
when the Realm is ready to start.  That way we can finish readying the
Realm once we know everything is in place.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Lorenzo Pieralisi <lorenzo.pieralisi@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm-rme.c | 51 ++++++++++++++++++++++++++++++++++++++++++++
 target/arm/kvm.c     | 15 +++++++++++--
 2 files changed, 64 insertions(+), 2 deletions(-)

diff --git a/target/arm/kvm-rme.c b/target/arm/kvm-rme.c
index 42e1d1e7b859..b3edfa8e0a95 100644
--- a/target/arm/kvm-rme.c
+++ b/target/arm/kvm-rme.c
@@ -13,6 +13,7 @@
 #include "kvm_arm.h"
 #include "migration/blocker.h"
 #include "qapi/error.h"
+#include "qemu/error-report.h"
 #include "qom/object_interfaces.h"
 #include "system/confidential-guest-support.h"
 #include "system/kvm.h"
@@ -29,12 +30,62 @@ OBJECT_DEFINE_SIMPLE_TYPE_WITH_INTERFACES(RmeGuest, rme_guest, RME_GUEST,
                                           CONFIDENTIAL_GUEST_SUPPORT,
                                           { TYPE_USER_CREATABLE }, { })
 
+static RmeGuest *rme_guest;
+
+static void rme_vm_state_change(void *opaque, bool running, RunState state)
+{
+    if (!running) {
+        return;
+    }
+
+    kvm_mark_guest_state_protected();
+}
+
+static int kvm_arm_rme_init(ConfidentialGuestSupport *cgs, Error **errp)
+{
+    KVMState *s = KVM_STATE(current_accel());
+    static Error *rme_mig_blocker;
+
+    if (!rme_guest) {
+        return 0;
+    }
+
+    if (!kvm_vm_check_extension(s, KVM_CAP_ARM_RMI)) {
+        error_setg(errp, "VM doesn't support Realms");
+        return -ENODEV;
+    }
+
+    error_setg(&rme_mig_blocker, "RME: migration is not implemented");
+    migrate_add_blocker(&rme_mig_blocker, &error_fatal);
+
+    /*
+     * The realm activation is done last, when the VM starts, after all images
+     * have been loaded and all vcpus finalized.
+     */
+    qemu_add_vm_change_state_handler(rme_vm_state_change, NULL);
+
+    cgs->require_guest_memfd = true;
+    cgs->ready = true;
+    return 0;
+}
+
 static void rme_guest_class_init(ObjectClass *oc, const void *data)
 {
+    ConfidentialGuestSupportClass *klass = CONFIDENTIAL_GUEST_SUPPORT_CLASS(oc);
+
+    klass->kvm_init = kvm_arm_rme_init;
 }
 
 static void rme_guest_init(Object *obj)
 {
+    ConfidentialGuestSupport *cgs = CONFIDENTIAL_GUEST_SUPPORT(obj);
+
+    if (rme_guest) {
+        error_report("a single instance of RmeGuest is supported");
+        exit(1);
+    }
+    rme_guest = RME_GUEST(obj);
+    cgs->convert_in_place = true;
 }
 
 static void rme_guest_finalize(Object *obj)
diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index df86ad387c56..04dd85ee2776 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -34,6 +34,7 @@
 #include "hw/pci/pci.h"
 #include "exec/memattrs.h"
 #include "system/address-spaces.h"
+#include "system/confidential-guest-support.h"
 #include "gdbstub/enums.h"
 #include "hw/core/boards.h"
 #include "hw/core/irq.h"
@@ -657,7 +658,8 @@ int kvm_arch_get_default_type(MachineState *ms)
 
 int kvm_arch_init(MachineState *ms, KVMState *s)
 {
-    int ret;
+    Error *local_err = NULL;
+    int ret = 0;
     /* For ARM interrupt delivery is always asynchronous,
      * whether we are using an in-kernel VGIC or not.
      */
@@ -671,6 +673,15 @@ int kvm_arch_init(MachineState *ms, KVMState *s)
 
     cap_has_mp_state = kvm_check_extension(s, KVM_CAP_MP_STATE);
 
+    /* Initialize confidential guest (Realm) if needed */
+    if (ms->cgs) {
+        ret = confidential_guest_kvm_init(ms->cgs, &local_err);
+        if (ret < 0) {
+            error_report_err(local_err);
+            return ret;
+        }
+    }
+
     /* Check whether user space can specify guest syndrome value */
     cap_has_inject_serror_esr =
         kvm_check_extension(s, KVM_CAP_ARM_INJECT_SERROR_ESR);
@@ -721,7 +732,7 @@ int kvm_arch_init(MachineState *ms, KVMState *s)
     hw_breakpoints = g_array_sized_new(true, true,
                                        sizeof(HWBreakpoint), max_hw_bps);
 
-    return 0;
+    return ret;
 }
 
 unsigned long kvm_arch_vcpu_id(CPUState *cpu)
-- 
2.53.0

