Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543495;
	b=xAoEbs4mu3WIiZ36I4xr1xOhUwdBsGNAWamnu8s7T3pymGw5cNrevXeT2qQ8+RkPqGwG
	 XKQme3Rmm7dc0KhkCGowtqp2MRcljzcYRKakkdAFattuXXl2KEACr6sDBwvAzQpJduL//
	 8FgP/QICR+VR60AXsM50oD3MtbsFK1+z+7D8t0hde9JPUo/Pb0+eQaB+1Fnn+rpfOYB0h
	 S24nC5xnz8IBmS2LPL20LOevwlf1m1giiecpJMBO24AEVNYwZNxyi+hDOaBRYPOnKQlyY
	 N/CACRkh1u00wyPr18yLvhnF00fbvrizkM+fEDC+u9YuFGe6RDD+fO9qIg01/Oqi9Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l7cfw0TdjsR+3R0sW/rw9uWVrC9z73bNOgT/MeSJe90=;
	b=0RwyGkCYlH6tZxcLjGbLvAfuJSjGyiQHRDo3iUemVBqB/DKR17gLfDyi6tN6FkKlyicw
	 QidjyyuReCXDtArN0dok7bDDc8yaicRs8qoo+uBOglciWI4g3qSYxjoRFouCMjjeS40ph
	 1oPMcEGeMkS9Qf2ZGzn9ITnhDHsi9VfF+ZZrOt9AqGJA0Gkmr3dJO1ByHjYRwRe68on6Z
	 dhC7L2Uq0asFAIUFdGZxNKXRV7z2bBsFKjtCy/kSs8ebSwI6iVOOZ1JigLMtfj0XOqIYP
	 74uC7Keg6XVeU0Y6XXI6EbJdWzO4B7Ot7+EOx1UFkiyQ+mCI7+JEJ/CWzyGu1A8gX+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Pwpoyor7;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F599606A31D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F599606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Pwpoyor7
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so868555b3a.1
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797543494; x=1798148294; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l7cfw0TdjsR+3R0sW/rw9uWVrC9z73bNOgT/MeSJe90=;
        b=Pwpoyor7aXiAltbqLLB+H4gI7YTrpAY/NJvkp+ooTIP+Hvrdl+rzmfahfh8otbyoby
         SxZMm74PB3tBpSkkCsF6N5tJdKArKWmm08++oHLmhA/M5z4HKVsn6DLhp3hEAKLLWO0+
         8B1PzarRj2uMEtNcrHRUYpKMNga3yiS+o8e1y+1DMbm+pkyXxDxQnss9s32vi8rivqKO
         To3NC2UUzZrK2p7ELZhjQdgu8/MCHDSGb8lni3NQo7KBaNWpdK8qaQRSwFFtkfreTLG1
         5U2ExW0ogXHHY54oSYSzcBusrJMn52xOLKBSfgI/Rsx9Q68mraE80VtmzZUVXxUkyPQI
         aLYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543494; x=1798148294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l7cfw0TdjsR+3R0sW/rw9uWVrC9z73bNOgT/MeSJe90=;
        b=JqK4+xY3UsFDGL7lZ8eZEoXLwRCPs6j8YoKO0G4lgDuWwhCrnK/vBOzQ3q+VHTTigM
         Mp36npI860UrGYvsvsrLQYWmRQrA8mw8LzxJSxNokfMhTRyl9u6R2kvXNEsex37u6XTG
         gIWuQ/DbqzWQNREyGhgQ5jaZavz12Fsacqa/vY5Cr1qiZIhmnr58wiM+hOxDmxQG+vWF
         tRvVr7J0zc2XbwVXtv7XsLERFi9PPGi3B/aBu0+SNSBw1vwpp9+NmDYPcN8e305UWJe6
         ArPw/JAsZ3A+HKX0yoRcinEdTXCjQj3Pn9nNVQX5qOjk9B7PCtq/c8UTR5Q7Ko1ORIqH
         bHlA==
X-Forwarded-Encrypted: i=1; AL+hErG/ho/KJPoo7bjlnFtND0N65NjFohNM9tnXNc48+X4VGDzd4ugn4vj4SU+e1syeGlpExVc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSCTFAco6+cFUT8ZyLDxpLKnX1MK8Y/5CoD3O/AU7l7e6HhWoT
	AjqQfUehIXBhTNv+zsDfgms1/nYYlNiTZ++CrPFG9i2LD1PHAUgjJRxlh7VEqVbigkE=
X-Gm-Gg: AZFdTZe+3vrVlkYQeudSYmmn00iHhtLWBcva5KF5jDxGLFgBwctoLppMkDwVyp7tTPb
	i3By1W0akF8D9v9y8gtw8V42UEwF6mxKOZnt34IxBmBeUgu2Et5PYnky/z3Mfe5I4gtkqAEx/a2
	RQw2T+utlvGwrhMr5TpxbIx6pstdbLBu5ap3JvxwHiuFRxdguBj0sJXgT+9nARtKxeXm6/zRVwn
	hnijXcnFEVTd5WxaBpgVpnbYOXf+OWwgTAQL8UStH2Toj/MtX33Kjmy5/Ze/fbOU+ZctdCyz4iJ
	gumgQUbxNlya+GvDGbcwGgFGmdyXvnbIsYTMkAYwvF/WzVY/ZfcVxZtgY2R5jSeQ+zK3KUpAe/H
	cwb0Ky+HOhhJYg4nGsNAxSEizQWtpESEYld0T+F/JNYrOFuyGbyEJohluvXJJld7Hh9C3KARyxm
	ay0a74MxtYHKLYbATK18jcFATqfduhn0gExTalCf+XdlE8IqqKymKql+WOj4COsztH7LRw00GJJ
	lsr4LfkKOWxkDEM6Mwi+bIplptBDRF8AK+pZTDWXmffO1n69Ougm06jLTkpJTyP9HycvpeXnfsY
	kUxixNoQf8zAJySQJ/sGcJgS9TRmZCp5IkdGjDQbQReB0esamq2n3Fgh2Ub/u5pbAwcA5ZQYIwW
	8
X-Received: by 2002:a17:90b:1c8e:b0:3b4:a90:7f2e with SMTP id 98e67ed59e1d1-3b96fe68a96mr2662036a91.5.1797543494325;
        Thu, 17 Dec 2026 13:38:14 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:38:13 -0800 (PST)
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
Subject: [PATCH v8 09/24] target/arm/kvm-rme: Keep track of images loaded in Realm memory
Date: Thu, 17 Dec 2026 15:37:42 -0600
Message-ID: <20261217213757.2945959-10-mathieu.poirier@linaro.org>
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

