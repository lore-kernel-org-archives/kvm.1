Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847403;
	b=Mzfdepsg9wAOYjms1RQXXi2FTJvblUxgMHfJq9uUADO+iPbvT9aAglLfmylFSqf0hLmS
	 31sP3bb92FVJy3BQlW7q1IPcvL7u4qpR/zODTC06GodG39RWaD0v7jjPaW/1GL6iR39lK
	 qSEfdaI8QN7CUJTQ5NxWNH5dxC5cAyuWIieS8FIY0/aEAQhKrC9K8ExLT4BO1XtyBZmS7
	 U8Xzz+w+R0z6q3nsWjyLwdj9JMu5oDp4ar46Af77DwyRvgo120iXht6dbSlIrbpn9wre2
	 K8A8+VPGME+bl7qUqJFes1ZSdQIQH4paiLgEKopHQme2MeO86ZU0Sw3IXQkTiSaGpqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l7cfw0TdjsR+3R0sW/rw9uWVrC9z73bNOgT/MeSJe90=;
	b=ig8CDDZm5CwBsFP6wfsZEbUGJsjjJX/t9+6oEVZQGHLQE/1OpTmFE2TEtS2Tsop/Exhs
	 zUCloYxipqrT+UWT+S83AasaPqpWDiAvsMGDEEz1jZEyywwr/8frDnF2iGIl/AkvvCK0N
	 b+Klff7DW6AczhzxAOYd/0mv0T/vYgr+JGBq0ImQ0aKFRV/ow4tqRAaHARP215+1U3UXt
	 kX0m0UzO/e2BJzWg7PsDtF/0EL0l6uu+/2NEPo8Nd2dHq5Zg5aBiGkpzmx7wje9IElMno
	 iPNCwNID+s7f4BXt2lVgqNzRT0B9Atcja4sVTKScOSzmTZYwCNLtVhjJ3PFwLcWjKMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=I2dmfixF;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B53606A681
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92B53606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=I2dmfixF
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f11330e550so9097155ad.0
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 12:16:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796847403; x=1797452203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l7cfw0TdjsR+3R0sW/rw9uWVrC9z73bNOgT/MeSJe90=;
        b=I2dmfixFqDn57vgnEVeogzQleA0dUaHKbNXY5QLOs6JNx3x2AhpyarlulO9e4Dsfxv
         vqU6lxhDEqf3FALxeI35K2xSmHsHe5eqOAsEFbMuXx7P5inU9DHwOzQa6ifNoDHoicEW
         lYZP3+RAdjVjtAsORmQUPQ+8DagGDIyYOTuXh/fBlvkxvXJARLw9Dwcr/gNdmWtuypNR
         vCKySooDj8ujBBi37WvyXujoCLyfU7LzxTw7vgGjWLq9qEPbXvpWXqBcch/uzx75AQAb
         eJwRfapQbquNnuPSkSQIHR/N02cmkJ95SicACW9y+0V8t+z16vL0x73Mdm4WPLEWxl6K
         rsTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847403; x=1797452203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l7cfw0TdjsR+3R0sW/rw9uWVrC9z73bNOgT/MeSJe90=;
        b=12btlp3u8uqEWEtxeLj88hzlrgNaLvlJ8MquBV8BON+MsQCe80VrXrMEjA5bfBRK2V
         HKht1RAv3SyChY/Q90LWZWzNxusR7eZ5WId1FihVtglKLLMdwr5mgjamU5tzZtboNSaR
         otX5QwFn5VLsmbS1201z11ptFA+Uvmehwhgk90faD1VRds2k4/pmk3vxGngDmiOkjgoD
         hXCJwqMt95TeI6NEHK8lsMpT8f8iPjaBtX4xOBUtK9ufwy7hd1ZXdnTj/FbrgZ+G4wR/
         qFkqbOdn7j369QYcWGseSYSgL5+q8Dq5ChErHR7QhmdRRcqGFTvQDfiq4bGWYEYja7Sg
         WpMg==
X-Forwarded-Encrypted: i=1; AL+hErG5Pflem5TfTayn+NO4SIWfPFaYEuC0C6Jb4gWKejX3LlVSAShT3mkPwwVq+GhPMJZ1MdY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFw0vb1cqKQOQpebNrYl+O1xpuZhPpIkaS36SkTSj+cC7cBZs6S
	yKVa55QAEGVgYsz/ml7TzL1LBukSQEbfg99eFzuM29LXoOiYVNPd+k7RyUW29dpDXOM=
X-Gm-Gg: AZFdTZfI7VRGY0lGRb2YxwmP8YnH1uuTFqSIjPWUjBDnalk4CQA0lOd84o21roaclOu
	5j57bs+rlNGi5piRhmYZqw42dwW0pyQ0nImYCu/98I8yrSyE2ayXYLAWiwH1cyBFMnbXyYq70AE
	DGMM6y6hKWd7KljXAPw5CNLEZLTt7PVjqJUL3E4SMeiKJFk8fVvrHe4YlT4uVQsJXgmngnA/67j
	wjWc1tpdHg0RcMgbk25wNxe8ArBxyWhfV3I2diRDjZxNpVYB0bCK0k4AjclU5YXbaxFQtOqjBW0
	7egmdfx7omo2gJzj3DJxFHuFQWlcLOKz21Wou+pV7QDLOko2gQ6meiTjA8wSxGF6m84dI54rqBS
	EHxrgK1aryxjqOpOQ2qMA6hoW4hXZOxYdZM6ln4i8BoEH/Cw9LYJcJBuZ9a5k78M+D1gdBjR0LW
	44kUH4XWD/68SGaeS2o4CkniB8B+P42OgjRy3y4gsLB5ERa0mawq50nrZ3XvzI7Ax/Ft33sIece
	12VMfl7nXoKr7RUtqDYffg6Enzxu5ji5ZwCYR0jw5nLp3D5qWr177peEsfIVlzJX8Br8+cyG9To
	DvK9Bb438TBfa+69dw5hLWJNiobTvdVtiUq8t3CjwXs5Fob5eqKYmig=
X-Received: by 2002:a17:902:d2c7:b0:2f0:25ea:8fc6 with SMTP id d9443c01a7336-2f42c43e163mr41639255ad.28.1796847402819;
        Wed, 09 Dec 2026 12:16:42 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:16:42 -0800 (PST)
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
Subject: [PATCH v7 09/24] target/arm/kvm-rme: Keep track of images loaded in Realm memory
Date: Wed,  9 Dec 2026 14:16:12 -0600
Message-ID: <20261209201627.358877-10-mathieu.poirier@linaro.org>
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

Add a Rom notifier to keep track of binary blobs loaded in Realm memory.
That way we can deterministically calculate the Realm Initial Measurement (RIM).

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Lorenzo Pieralisi <lorenzo.pieralisi@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 hw/core/loader.c         | 24 ++++++++++++++++++++++++
 include/hw/core/loader.h | 14 ++++++++++++++
 target/arm/kvm-rme.c     | 30 ++++++++++++++++++++++++++++++
 3 files changed, 68 insertions(+)

diff --git a/hw/core/loader.c b/hw/core/loader.c
index 5cbfba0a86d2..644d55c9e0ed 100644
--- a/hw/core/loader.c
+++ b/hw/core/loader.c
@@ -74,6 +74,8 @@
 #endif
 
 static int roms_loaded;
+static NotifierList rom_loader_notifier =
+    NOTIFIER_LIST_INITIALIZER(rom_loader_notifier);
 
 /* return the size or -1 if error */
 int64_t get_image_size(const char *filename, Error **errp)
@@ -1201,6 +1203,11 @@ MemoryRegion *rom_add_blob(const char *name, const void *blob, size_t len,
     return mr;
 }
 
+void rom_add_load_notifier(Notifier *notifier)
+{
+    notifier_list_add(&rom_loader_notifier, notifier);
+}
+
 /* This function is specific for elf program because we don't need to allocate
  * all the rom. We just allocate the first part and the rest is just zeros. This
  * is why romsize and datasize are different. Also, this function takes its own
@@ -1242,6 +1249,7 @@ ssize_t rom_add_option(const char *file, int32_t bootindex)
 static void rom_reset(void *unused)
 {
     Rom *rom;
+    RomLoaderNotifyData notify;
 
     QTAILQ_FOREACH(rom, &roms, next) {
         if (rom->fw_file) {
@@ -1290,6 +1298,22 @@ static void rom_reset(void *unused)
         address_space_flush_icache_range(rom->as, rom->addr, rom->datasize);
 
         trace_loader_write_rom(rom->name, rom->addr, rom->datasize, rom->isrom);
+
+        if (rom->addr == -1) {
+            /*
+             * These blobs (ACPI tables) are not loaded into guest RAM at reset.
+             * Instead the firmware will load them via fw_cfg and measure them
+             * itself.
+             */
+            continue;
+        }
+
+        notify = (RomLoaderNotifyData) {
+            .addr = rom->addr,
+            .len = rom->datasize,
+            .data = rom->data,
+        };
+        notifier_list_notify(&rom_loader_notifier, &notify);
     }
 }
 
diff --git a/include/hw/core/loader.h b/include/hw/core/loader.h
index d9431e8a8d12..e22f587627f5 100644
--- a/include/hw/core/loader.h
+++ b/include/hw/core/loader.h
@@ -342,6 +342,20 @@ void *rom_ptr_for_as(AddressSpace *as, hwaddr addr, size_t size);
 ssize_t rom_add_vga(const char *file);
 ssize_t rom_add_option(const char *file, int32_t bootindex);
 
+typedef struct RomLoaderNotifyData {
+    hwaddr  addr;   /* Address of the blob in guest memory */
+    size_t  len;    /* Length of the blob */
+    uint8_t *data;  /* Blob data */
+} RomLoaderNotifyData;
+
+/**
+ * rom_add_load_notifier - Add a notifier for loaded images
+ *
+ * Add a notifier that will be invoked with a RomLoaderNotifyData structure for
+ * each blob loaded into guest memory, after the blob is loaded.
+ */
+void rom_add_load_notifier(Notifier *notifier);
+
 /* This is the usual maximum in uboot, so if a uImage overflows this, it would
  * overflow on real hardware too. */
 #define UBOOT_MAX_DECOMPRESSED_BYTES (64 << 20)
diff --git a/target/arm/kvm-rme.c b/target/arm/kvm-rme.c
index b3edfa8e0a95..ca90bf5af890 100644
--- a/target/arm/kvm-rme.c
+++ b/target/arm/kvm-rme.c
@@ -10,6 +10,7 @@
 
 #include "hw/core/boards.h"
 #include "hw/core/cpu.h"
+#include "hw/core/loader.h"
 #include "kvm_arm.h"
 #include "migration/blocker.h"
 #include "qapi/error.h"
@@ -24,6 +25,8 @@ OBJECT_DECLARE_SIMPLE_TYPE(RmeGuest, RME_GUEST)
 
 struct RmeGuest {
     ConfidentialGuestSupport parent_obj;
+    Notifier rom_load_notifier;
+    GSList *ram_regions;
 };
 
 OBJECT_DEFINE_SIMPLE_TYPE_WITH_INTERFACES(RmeGuest, rme_guest, RME_GUEST,
@@ -41,6 +44,30 @@ static void rme_vm_state_change(void *opaque, bool running, RunState state)
     kvm_mark_guest_state_protected();
 }
 
+static gint rme_compare_ram_regions(gconstpointer a, gconstpointer b)
+{
+    const RomLoaderNotifyData *ra = a;
+    const RomLoaderNotifyData *rb = b;
+
+    g_assert(ra->addr != rb->addr);
+    return ra->addr < rb->addr ? -1 : 1;
+}
+
+static void rme_rom_load_notify(Notifier *notifier, void *data)
+{
+    RomLoaderNotifyData *region = g_memdup2(data,
+                                            sizeof(struct RomLoaderNotifyData));
+
+    /*
+     * The Realm Initial Measurement (RIM) depends on the order in which we
+     * initialize and populate the RAM regions. To help a verifier
+     * independently calculate the RIM, sort regions by GPA.
+     */
+    rme_guest->ram_regions = g_slist_insert_sorted(rme_guest->ram_regions,
+                                                   region,
+                                                   rme_compare_ram_regions);
+}
+
 static int kvm_arm_rme_init(ConfidentialGuestSupport *cgs, Error **errp)
 {
     KVMState *s = KVM_STATE(current_accel());
@@ -58,6 +85,9 @@ static int kvm_arm_rme_init(ConfidentialGuestSupport *cgs, Error **errp)
     error_setg(&rme_mig_blocker, "RME: migration is not implemented");
     migrate_add_blocker(&rme_mig_blocker, &error_fatal);
 
+    rme_guest->rom_load_notifier.notify = rme_rom_load_notify;
+    rom_add_load_notifier(&rme_guest->rom_load_notifier);
+
     /*
      * The realm activation is done last, when the VM starts, after all images
      * have been loaded and all vcpus finalized.
-- 
2.53.0

