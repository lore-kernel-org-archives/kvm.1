Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543483;
	b=e44d2CYa20o0gk2wSQREfKxz9hmYi9y/Ng5F0ivrEmAy2PmbztRwNy5w5owUHvKZk2sS
	 RRsW2avWRnIFdAjF5dIjZkA8BKeO7azPbLqfWBTtUnL7YFekfAMjzoQ720tupFFQtYSEW
	 uUkBDPqS4nNtCf5/0DDsdu8VLa+9yQ/E+tZE89k/VL2m++DB/1S22Yl3DmlCMc6MVPOn9
	 B4cT+LARTZyhHfMlSi91zy6gi5OdsWKrXIZBby20/4sjUGvkg2mnuzFODzGfcpF0a6XX7
	 8WQx6nYtepsyROCwHPqZi3ZSiEBuuJ8meZbfLhQW6I9sVp2QzFUSMqu7n1FfFMVp/+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yapDCwWaYL/ifQ/Kzw3oTS0oi9kFrUFgO9QVSEe2wOg=;
	b=QderAESe6lxYHu1l5E5tEaUw49dNVDfh1X9AktfqZj8ocCs/OSK4AcDbVZUmjYqd0R1B
	 6Gnz1PLCjBHqtdiz1MMaZEpDr5dqf0O/0SISEQwXaPHYgqCV+LqCLQJCSNvHLIpBz7J9O
	 CDg+Uar62b+rJDljpasgFVQlPm9Z1QZ3Pd0YYW1Yp8MVc7vsEn8Esn/CK5ylmoq2zwa4/
	 z7O0rYRXnv5b1Pw4FhukEof59Pwx2jA8EI/BhROriR/crPiepE3LpQ+HRRKcqb3bgkkWX
	 LMAA7Gm/b+kCb1Efs5h4k3kb0UM4ahLsoLVbPH6BiKd5skJzuyuxz2ht56iGEli65lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OYcmw+Ra;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270D3606A32E
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 270D3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OYcmw+Ra
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso592619a91.2
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797543482; x=1798148282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yapDCwWaYL/ifQ/Kzw3oTS0oi9kFrUFgO9QVSEe2wOg=;
        b=OYcmw+RaN8o4QpszofCu3gH+K3CghPtBB4mPKcc4apHNo6pgcjpP05GA/F2ltIPt52
         4r5YxQUyK7BezsCTdEv4b1Hefx3WtdUmVHnIVwIg+CvnkiNh4yNr7bE6eEyXnx1srhQO
         jJqIF54wDu7vjz/pMhPH88J8i+S/bx6f82SLjfHiHL+0u+KV5C7aKkIwRDmPjCE5JJqm
         kO+elX5NK9SmNJdQd6pCIpwfDVstR9LgqiP78OQ2hc6Uzhq0cnXcDUK0W8XCZw5hoLNQ
         3HgtUtOT9bDhFc91pJdpNx8afTCU8TiVouvQwBjg5Bv8Q6E26uyZLp+aKM14mObdcWg8
         3DOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543482; x=1798148282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yapDCwWaYL/ifQ/Kzw3oTS0oi9kFrUFgO9QVSEe2wOg=;
        b=acoVziYoNfpG9Rsz2hKk/+xw3wc8z4Q30aGXtBgZK5q0wCSZB5q9S6F+g7U4IybHul
         xlZOYadLgIwVDnMhKn5JeUw2f6kolgO0uaFT7bfYWBFH7vcON0RsClfGeIkrU6A9w3zX
         /uiZrH8aJVLKrQu0cS46zP+j3dXDzD8qL+aE5Qroqu/nsOWiXlgGLL0NnYYtEhG2fmPV
         ujAGvQ+iPTRKzBTKE4IoGXE3SM28y3CQTmH2fdmIPO0zTr5/ncdcMkpTxtqMMJqWjOYn
         KU6uKaMo5wzFUo2WDKJ+DooB65G9ifv+Y495I5dTK8RiHY7pkHj+tlK5i5eZ7B3IjbUM
         UVNQ==
X-Forwarded-Encrypted: i=1; AL+hErGCSGkiDJEtrT5cpc+cxE+BF/c8BYqMwqX8qGanUYk+HZwQrivDIu0mTebt7yykc0xbqBE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNe9kxP0GY8PapnHNesKstEy0PCVQW2PNfv4SGQTJ1F3x+2lkM
	08KVFd7c0E+TdU6I4fwAMaVNedX64v8oSojVGnJMMOM10V5v7HiCzWqrh4fySYAr09E=
X-Gm-Gg: AZFdTZcSd8zAPojgMk5zteU06MbNU18zmcMsRvJxzhZd2bf/VXx5bt/U1w0n2bJrVK0
	bnjEIyS+z6GY/WPsClnDPO9PXjz5JkPv700DiPJlSAJlw34YzmAG+ULpV+Zo6WM5ZnrTf7QJlEq
	6SSwI72pgq2BF2acGPdFrzkpW/dgXJpYXwVwM1bON19/QRZhEWpY/9njsyRLnL6JLcoRJ85uycj
	MTwBGzG9kKMg6eaAjlkkwZ6wAe/PGVc7fa9KIPSKGQfuoe4LVVRcX0H1pSbBGSjmUs8K2EsGuCd
	pDgEfhb+4gNaOooc3p6O79HDxQx87qkiSZM1wlGGQ9vGzKrit4XtVqnRuQP84KAQd9A+SDke8ek
	tUrjy900tkIXps6SnMKZHOd02K3F+FBFY7t5b6MBb38y8zjsa3ctNUqiQCqVo8CV7GVyb2X3TBx
	LVs2AuHkpiMFvI4UJbnKJXMtXLH2y9nK3FCvw1boU+2G431Y92Aghqsb9YOXM4wnshtOGQde4aO
	woCiVqrtLUEbRziEawIVHCywk1taIgrmJiqQkOIQDB4XCQKv6VebIONZqZKcwZFgqCmBz8Ycm/4
	w/eHP2Ut0+bivsmHTlE1ErThU9aF+IZTR3Bm4boXw/lZ5kkCID1FMXBqdwxgYvzraTg3oBcOUjz
	dGGQqXfqQu2w0F2zBf+9hzw==
X-Received: by 2002:a17:90b:1fc8:b0:3b9:6260:318c with SMTP id 98e67ed59e1d1-3b9701a1d79mr2498478a91.39.1797543482327;
        Thu, 17 Dec 2026 13:38:02 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:38:01 -0800 (PST)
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
Subject: [PATCH v8 02/24] target/arm: Add confidential guest support
Date: Thu, 17 Dec 2026 15:37:35 -0600
Message-ID: <20261217213757.2945959-3-mathieu.poirier@linaro.org>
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

