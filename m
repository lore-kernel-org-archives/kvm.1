Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543485;
	b=ElNWV86K6oLF+kwCrDjtXwzT70sJXRD/AFz218tyTxWoFknp/Z4KAWgT/0t0bSQK1YAN
	 SfZSABvseg9JfMglO2BNuGPpey4YeoApFspJgT09UIwsbwVtP702i+FeFexrk4XyV+JZ0
	 zhDig5hvoBbwiAmwiZUUhR8IJyobLYYz6T2YquNRVJyWsT9OgtGpSm9+sYmziDxaoHh7h
	 9Y1tYXf9NlZ5NThALoWjaJBksrsTzl5FTdEbfaNfjhkayPpWInIeKopFIlwhaFM97vhE2
	 XeRUJIHVGZbhsnnAs6G3o2WfKTGExUCNJRpPLg77+vhvXBzmzJ65hIzdNqd4fHxV+lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=APq0rgpfgD0cfK5j1kfRyGHVlYdjJtePZaGLkcs8ieg=;
	b=4G76/GClOg2DcQQVESTHvA/yF2Yh65HPm52xtyJYilWpcZ4Bi3Zei9nj7EqpRPmhaSZx
	 0ItlAYMbjlPFrvwp/+H7VMCngHB6hD05sVmc5NVdCMQw0aXxyHT9uPc6Iye/VgQ0kWmyI
	 a78GMtwC5mQZzL/kPtjFMYaZ7oS+wCYwuxprWUkj3qoXwVjxDY3iyM4d1WMB+/UqS79Yu
	 vyHK9amkca9LImrMicG9x4Wa5C21MTPGysjtbxyBvXsBw1mti0AEnZFTIhEvtk7J7svhK
	 yCBOPOjd1BUmerItP83ZfLZy5jTGO8v4Uec2KBNIot7Fz8SS0e+ZNPBSQMnBHfKcWsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XFk5G4Ag;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E21606A32D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16E21606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XFk5G4Ag
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso722520a12.0
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797543484; x=1798148284; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=APq0rgpfgD0cfK5j1kfRyGHVlYdjJtePZaGLkcs8ieg=;
        b=XFk5G4AgPN/Rt9sxLwAptn8rOEa6SC7nZdUjVXASf4sLfCqY1U8cVDs97Im7u+io2P
         J7z8opFPJdlSXTyN8urV+beKbVr7lqysXCpazeEv6FHYB+fv4/n6BR4E7f0kek0i8j9x
         0ti+LXskl8QsFHhJDOZUYdO+PsoeH7F4FnIf+NyoLlRC6O0vkhOkD3x40V7UQN43qOKZ
         XLM2k8kLRGpNeFvDDK3+hn8/xqS2PpkRfuDzTkKw0w1vy5izXACaXanz0y2ANInMo7SM
         VJlA1KgGLMEIh5JZezvv5bBZhPIJwO48HMIAQq7cYoql/3u0CIul/6eBzc9VByjDL50C
         Ag5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543484; x=1798148284;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=APq0rgpfgD0cfK5j1kfRyGHVlYdjJtePZaGLkcs8ieg=;
        b=yh19QYBFQE8M0xKV4UutUVrZsfv4dh3+Mn3S+du3s2OxUGi7mrE1vFChrhoGMAnm/+
         ICumdXxGjoT7psJfpyPtaQ+o6sHyYT2C99VAPgv8RYQEEr47UByaxoIgdUEBcvbuU83P
         GSKrAgvEIwu6CyTPCpxLWN3NMu0SgS+6DgERqFe//+yv2FrGwrVEFFjrPIIg1RkaesQb
         XDUEY6S0524Csgqy0hrv+tLr7KY2bbCX26oL9UDdLRnpi8Ei/kY4wI/+QmaqJV6gB4iD
         GvGHbrMTLPQPqHkS1xS/Ez6yTXRnCZG8Csj4Ubtr2BKl/IRPqSX2+X9VjDzlJcprglah
         Rmbw==
X-Forwarded-Encrypted: i=1; AL+hErE2wQwLMVE7QY0R5Z5pUEFFL/sMHBeZgbegAvRHnOLlQA0ykAINeplGV35TzxAoPVZx398=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKfoBfP2xr+bJxQj4pss2/vLtFnNVrytNOY4jZ2Bmi1XFzgToB
	l83XrPQsSiTJJS30lLNxDzQl+3IWH7YZ2BLjv9ftU030pgjd2EjCvoabH9d4HIqZF/c=
X-Gm-Gg: AZFdTZcbXMzeuB8MID10UWrw8hsmjcMkul7KUjW+KsUpasIUC73045FMLlMMchluIVx
	VNzM8ic4dK51NZx76IPua/7+Axflp0IP+tc3Gy7PDyZOAw1JFBWVI4QnV0xOF7QY+NwiAo3N63c
	ZLM3WMT2sKw8xz1H6OlP24sJ957oVEe/TdtwztDnDHYHNcRh3l3kk+SNx8J4fSptUYXFvqQZ76h
	/RgnX2lkPu/04XJzy0K/bdkFt/vkExJV8gxZH2Q+g55FIKeKGbjVJwFlfYnrW0sFOAnIo4CKFwR
	mcHt6KQAcZIKG9LcpHMHYqs1WTruiAUcHps3oo/nEpSlLRgkQF7eI//DXzoeT0/WW6fZKHX8XUJ
	Cwc0hzaNRqKFs6pJeJHLszfwtEZ9FuRjBWrAZs0PGlcC5ZrIvVYvCq2iSt/+q2ZiFhAX6KClywu
	5lC+BXrrkaV6pOJbmU7DcP5urlvovMj2oTTmCrjR7o4jHknCh3jDaPftjtgQHG3Bo8sAPg887sk
	BaptqlZEDp3AqknQc8DHyR6XLggeD69mtuGD/EjSXO7Oce0qDodBRSctasCgAiJl6UXRT18CkeS
	jj6gqtdt5YgfHVlkcwJahURyaf6ua4CYOEbFOapG5uqrELIW9fdflYaRJLa2rEb4yIPmUnP0Abd
	T
X-Received: by 2002:a17:90b:39ab:b0:3b9:5a57:2f9b with SMTP id 98e67ed59e1d1-3b9701f7364mr2381746a91.19.1797543484024;
        Thu, 17 Dec 2026 13:38:04 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:38:03 -0800 (PST)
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
Subject: [PATCH v8 03/24] target/arm/kvm-rme: Add mechanic to initialize realms
Date: Thu, 17 Dec 2026 15:37:36 -0600
Message-ID: <20261217213757.2945959-4-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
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

