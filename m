Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847394;
	b=n8haINk/Wrr7eYkansBz2LGXHMJydLr9HeQvkjUeOOECBZaWwHBdLqCSDNDKC25h8AC0
	 Uj2suxrIfMndIbxeJjiw7pH82dH8QV5oJeEjReKnwOI308sa7fGWabwXmhQwQlwFHjFCL
	 u1j0i8IeRZZl1NL6Q20VDO80oDzmb89iQRO9ORze9IFlM2zXXqu0UvQyhQy4up0D4Uz0c
	 nay4uwQUHxncJNnAvw793teBrl23BRshsSaAHJsa6ndhp4AMxbrc2eKBqWzTycpom4bsF
	 LAoSVKIX/bw8py9hDvcIPzKKFshhzyOIHB5bSn+M4fZaXK5ImI2P70ZA0/HQBm2xrEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yapDCwWaYL/ifQ/Kzw3oTS0oi9kFrUFgO9QVSEe2wOg=;
	b=XNI6x1MnGfC+T3C9KveUZrmwwx8N5HPp59W6uqH3NY+chakpfSEnE2RUfsDG4itk/Or0
	 3oPL7X+mGttoeMShnaKesogWH1/w5H4h2fZ/ER/L0ZJ1Hwo6iLNKmiw6oM76xvMM00BRQ
	 RCFvzfOiGJYU5KmUbmHSOWdy1NCmU6hZ12xy8a6Lqx1jlaNfoLBL3Hvui5ufUchaUJcMO
	 iBwDh2m5ooXT4PSTRErBumGx8kqUp/pX1FUn8F0kHKPcBzpz47dOoHnIlE4BS1H7K7v+c
	 H2ewZiqW7eornbWigtd+p+iuzZlKzvzmaEkly7EqLG/1v+nkbjVSxum3Udf5ZtDpJnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XKahIdKm;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A003C606A323
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A003C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XKahIdKm
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0621eec70so12280105ad.2
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 12:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796847393; x=1797452193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yapDCwWaYL/ifQ/Kzw3oTS0oi9kFrUFgO9QVSEe2wOg=;
        b=XKahIdKmAT7QmUMdPBrbdMqjj+UDYyPGFWFX1kdkPXlalDZaglCu4uSIPd1XUWZz21
         EKJGE+liFkPgyRvzMH/bMTcgk60vcwIa+YbyTtG5dN2L4Qwr+X0DgiQSu1frOtU/OghJ
         pFmYR4A7DAjrB3Fr9vn0RuRR9Y/ltYJowoGLt9SqapRfv5rGZ9IWfbuV5ZxyG5oru8I5
         3ZSC7GQw1zquuU1sJ4HuAZ5u3nckQraPg9i2pKVoKxE8/IM9golujTq9pbijR8V7wNti
         s2wXXsZFPvbZVFbWv8Gozd6h0/Kaun1Wyud8Ak8VQY5NYmcdIs8NQa42AGxFCocdzGo8
         ALEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847393; x=1797452193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yapDCwWaYL/ifQ/Kzw3oTS0oi9kFrUFgO9QVSEe2wOg=;
        b=jnu3HQWc5MPXCbOUR0rTxbX46qVo8Y8k9IG+QWB8QyPduwdsmP5tl03U29uEzbGVF3
         QTyjXymOR40dyaj+InaZexExn2RqOYmyY6d++AroSLnMh3j74C9tUQOyWzSOJyIyJkaK
         TemAiFdHEsmpZ/wrNH69orArnZZyTuheTvvcyfIafIOuEPlUItSTY//7Km4KixPhgerM
         ZSwaS2N0K4pi2XsSnM5RQxanCn6i0d+G5PFeeuDk/08M8Ohb8aWLWUuM89GO6l7Q2PFS
         BZY0s/h4dmf17/CMCXmIGpOeEbl9KyUdOi6h3d5/sje1o+p3ozZKgHU5aJCEjMMq1b6e
         oWBg==
X-Forwarded-Encrypted: i=1; AL+hErEr7iBK1QNIgairh5DlMWJISEe0IL03xuNKnbDwCmN3bydgC57CpcwTiDX43QZc2VIK28o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBICMMYYEYDcpr+tVugWOA25FKdNM1flv6jJ+Hwg4xejkUsqMs
	IHzsW2aK4PHU9Pxrh0ugZkAp9+ixxzcttXU8KTRXyZJks5r2vh0gSyOM74ae3s9svi4=
X-Gm-Gg: AZFdTZe/e7XeIWDx37qYw3ypDeQgpGJftE+VXhN74ZdaLrT0QiTiAtdqeIMVFz0YmXn
	TjG+Yu7UU3D1/Q0RdSdIaefO89aZGFtA5rUaMqt3bpl7XxV6b6Yt4Jna5HYbGpoXpOe+LMzzTrx
	A+WgWep/foAG4wjzq2iuvJcQW2vSAV/PB0Aqkj5zcgl6y7rzbslEx5ven3lGuTlVPgylJFYFD6e
	S0CC6Y9nxouUsMV8k/x2imr49Et4zlV/KHpFPVXYDiP+rYEOcV7doXEA9vk7jXngXSg3MtCX5gs
	Nhemmx66TwxenxsIB2OqtqbvmkSFzXjSiDx4VnrSLY7a3LxHWGycj0pefxu6Tu3n/sI38Zsklf6
	teI0xgws/8/D8ENwooFe5Ps5Ze0AEqT7lTdsfzgAiu6z4zA6K243dpsN/hgrk7mSKhCU0U8so2a
	rAzxfR3MwzPuSwjaaWf4CRwmKsUHrgNhkWwupnlYPFBXUKFQr5PSa++LGHR/eQVbAS+XFfx1UTj
	UrvT0FyeKAmImCrOyXl+T1eCtCGhBkiAkxIqSwJLCdhm9Du2Pv1RisQLkF7LYTJ9rBOVJLI+e/V
	Irayu9ceG+QehfVJUtnwi7R6DhdNVzooZoz/xoIOT/K3a2huqYkgcEcJrkXniK/YB0bE2TPMvX2
	L
X-Received: by 2002:a17:903:1d1:b0:2ef:effd:4606 with SMTP id d9443c01a7336-2f42c34a4a7mr45311585ad.2.1796847392798;
        Wed, 09 Dec 2026 12:16:32 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:16:32 -0800 (PST)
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
Subject: [PATCH v7 02/24] target/arm: Add confidential guest support
Date: Wed,  9 Dec 2026 14:16:05 -0600
Message-ID: <20261209201627.358877-3-mathieu.poirier@linaro.org>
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

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

Add a new RmeGuest object, inheriting from ConfidentialGuestSupport, to
support the Arm Realm Management Extension (RME). It is instantiated by
passing on the command-line:

  -M virt,confidential-guest-support=<id>
  -object rme-guest,id=<id>

This is only the skeleton. Support will be added in following patches.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 docs/system/confidential-guest-support.rst |  1 +
 qapi/qom.json                              |  1 +
 target/arm/kvm-rme.c                       | 42 ++++++++++++++++++++++
 target/arm/meson.build                     |  5 ++-
 4 files changed, 48 insertions(+), 1 deletion(-)
 create mode 100644 target/arm/kvm-rme.c

diff --git a/docs/system/confidential-guest-support.rst b/docs/system/confidential-guest-support.rst
index 58732d658f95..2d0b5c1b2654 100644
--- a/docs/system/confidential-guest-support.rst
+++ b/docs/system/confidential-guest-support.rst
@@ -44,5 +44,6 @@ Currently supported confidential guest mechanisms are:
 * POWER Protected Execution Facility (PEF) (see :ref:`power-papr-protected-execution-facility-pef`)
 * s390x Protected Virtualization (PV) (see :doc:`s390x/protvirt`)
 * AWS Nitro Enclaves (see :doc:`nitro`)
+* Arm Realm Management Extension (RME)
 
 Other mechanisms may be supported in future.
diff --git a/qapi/qom.json b/qapi/qom.json
index 47fb6306a427..491fa2d98bbe 100644
--- a/qapi/qom.json
+++ b/qapi/qom.json
@@ -1304,6 +1304,7 @@
     { 'name': 'pr-manager-helper',
       'if': 'CONFIG_LINUX' },
     'qtest',
+    'rme-guest',
     'rng-builtin',
     'rng-egd',
     { 'name': 'rng-random',
diff --git a/target/arm/kvm-rme.c b/target/arm/kvm-rme.c
new file mode 100644
index 000000000000..42e1d1e7b859
--- /dev/null
+++ b/target/arm/kvm-rme.c
@@ -0,0 +1,42 @@
+/*
+ * QEMU Arm RME support
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * Copyright Linaro 2026
+ */
+
+#include "qemu/osdep.h"
+
+#include "hw/core/boards.h"
+#include "hw/core/cpu.h"
+#include "kvm_arm.h"
+#include "migration/blocker.h"
+#include "qapi/error.h"
+#include "qom/object_interfaces.h"
+#include "system/confidential-guest-support.h"
+#include "system/kvm.h"
+#include "system/runstate.h"
+
+#define TYPE_RME_GUEST "rme-guest"
+OBJECT_DECLARE_SIMPLE_TYPE(RmeGuest, RME_GUEST)
+
+struct RmeGuest {
+    ConfidentialGuestSupport parent_obj;
+};
+
+OBJECT_DEFINE_SIMPLE_TYPE_WITH_INTERFACES(RmeGuest, rme_guest, RME_GUEST,
+                                          CONFIDENTIAL_GUEST_SUPPORT,
+                                          { TYPE_USER_CREATABLE }, { })
+
+static void rme_guest_class_init(ObjectClass *oc, const void *data)
+{
+}
+
+static void rme_guest_init(Object *obj)
+{
+}
+
+static void rme_guest_finalize(Object *obj)
+{
+}
diff --git a/target/arm/meson.build b/target/arm/meson.build
index 0369f96b4cc6..9d322a7aad28 100644
--- a/target/arm/meson.build
+++ b/target/arm/meson.build
@@ -31,7 +31,10 @@ arm_common_user_system_ss.add(when: 'TARGET_AARCH64', if_true: files(
 arm_common_system_ss.add(files(
   'arm-qmp-cmds.c',
 ))
-arm_system_ss.add(when: 'CONFIG_KVM', if_true: files('hyp_gdbstub.c', 'kvm.c'))
+arm_system_ss.add(when: 'CONFIG_KVM', if_true: files(
+  'hyp_gdbstub.c',
+  'kvm.c',
+  'kvm-rme.c'))
 arm_system_ss.add(when: 'CONFIG_HVF', if_true: files('hyp_gdbstub.c'))
 
 arm_user_ss.add(files('cpu.c'))
-- 
2.53.0

