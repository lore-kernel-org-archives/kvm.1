Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543513;
	b=Z9z3QLx053a8PetUPUYGU4GyrcKNFklXRAf6UI2mB5bWkjz4kYSbJupNwslhxnuVrsfm
	 OEArm8notyCK+pCeh0QmZzxx4Z5crR2jqfXXDxMAm3TT+8jOMzG0Sm2+6t8ZEDd4iuF/f
	 L1881Q6cIO/s16+eebkyItlFLe2V2YUyJDrW+yq3nBR7nkS48q8+wH6aQkDDkuW08WRwY
	 scy6JFaN1jZw4FteZYOAl0LyORP6veexPqjeKdYTJ+52AknDIQyd9CzJ+4D79d8+Icqmg
	 ASgkSUOMwuc59i2DIaFpIDf1dmPRW+Dk+P2mChxmPuefWkST9yd7oM8UGKP13rnQoBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2v6GFCmmyVopOT4+6X7oJautrva+0tDipmVQjAHAiYU=;
	b=yfcP8bHfnfuqO3E/CN+LnnzqhdclDZVZdMRdTlDc+oBQ0vbMaJdW10CeZkus1tjBAwXy
	 0QorClgJ8p3Gv5tP2jiJ+pXUxysyTTPUNW+/wDYiFlUZQzOMClUT+J8A1YsAACF297g1Y
	 8FKPs/b/isnLbiPSOaxgVl1RBhWnAJMo5tdHDPgr16gUL5Rv3DIh3PHSp28IFP6Kre/6u
	 9lEE9ckOhII6FWiellkcXaMfFzuHhWlwqbCpmjfuWpCkXC+IyQ498HJwYMPwh0he1K+r/
	 paGCjOMuwQF9EaGHJU8qqqJC0/XFy43SM0+XEj6xjRCavKPOC2xumQv7QwibYgTYfgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fndz4aRj;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62291606A333
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62291606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fndz4aRj
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso889638b3a.1
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797543513; x=1798148313; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2v6GFCmmyVopOT4+6X7oJautrva+0tDipmVQjAHAiYU=;
        b=fndz4aRjOyEycyAWl22fjYIVxlEW2TrLGnVwLIspsrkzMR6QGyPIqE4IyxQYFjweGe
         RPcXdkKtACuF3BCAhNe82xPZd9+tIR2qeZK6azz1HExi75cKsXQ71LWzkPG4lJAB1EZ+
         wo7aONKCTVDbjUcBXohC9awpB93q2gRNmoKO5ex0LQQPUCdKpSDkdoroQWDGYM4CWe1D
         n4I/ymVWHQX7j4lIORHUFRVHsZfscclmhY8NfsYFBc0ZZOcjQnSRxLZgnnL2/bnQoMks
         PjqAdPdFq/kl5UIGV0NFOe/Q24Zxx5mTDARoNsTERZsGW1LRM17JFJsZRrLNKleel27+
         3EKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543513; x=1798148313;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2v6GFCmmyVopOT4+6X7oJautrva+0tDipmVQjAHAiYU=;
        b=a9YdwLSd+XXCkh61M+Os+DUsHzjsx9SrMkjK9s086P3Kh8X/Tlgqv2PpHWGT/Jcs69
         Xaz807TLU3t8r3N13lI3XeevWPnHh2BtZdm/r0jRf0U4EGB5otDnXeOD5hyI4YcaEni/
         /XdXwcQGLKV8Dl3dGDycSCZeaPu7//QvyzoIr2b0BEwgyPqkWcwXllYZTmWNDrhG1Sdb
         Q7TJ1WdwHKxqZW6wfQ2/PWHfra18VIrvTugNrYHfcOLGw90G1f2zw7m5FD/ocCYnnTWg
         qMmtzFzVJlKW4ba/hMXbjFMaOBQFfltZagQfWr2NbFgrzYEK39zWGryVnuSrBdRo7C87
         1KFw==
X-Forwarded-Encrypted: i=1; AL+hErGfIVyeCWYqZ1FrssJlaK6w2A+TdLZ4ubjjioHonY/gf+zZ1ubszWasy/z/iRH9qza3HSw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwwa0XqlhGN3R/mrudxvofUYfe6v5SYFdqc1dcVmaGyS1ro56u
	e9QaTiTiNkIUn7flK6BRxlWbPEUBGz2f5ba464LpNsFXXV3JjfImNgGvE/UjbuvRk40=
X-Gm-Gg: AZFdTZfjshSbAuuba9T8CS/gmrQgVtt4IEzkrhNfXmEgyG6nLP8B6WhcOXY5hO8zCxQ
	UVcNwAXjtzfS0MabMppAmesD6fJtih58v2DMD68B8W2oPfh/NP8a6aTeEspvHkhJy05hBybwLIU
	Y5QeptStW0IBR7fgOX185VrTKhgMrXm3R6LBVg06DFipAWAR/qEHFY7eEusLIrl1vTTZt6ZMnxB
	1cKYeT7SfwB9rwgBde5a9/991UnDkye+6krcxK7zryzFDOcUl2tZOPEmwbNPggwVV3NQ1SavmeR
	drz+oRI+ptiQ/CTuyuvxB0dbaiGS2S1jG8xbxEzaHKzSf7wMwAbWHHoH4ANKkC4geJz7c8tWXBx
	SZLZm+fa2WIcwLvUt0AqEJc/eyryG6gr8090zZ7ZPhYzHlTRlXNJTRB3539feCQw46YUkptRFLE
	NnKVSUGtbIxyVTovFkxn/glUgiHRWJr224fNKCI+SrlIfHQHK0hJqcIyacyTbnZ+JiqAsE8qUdd
	+lKaDOLsbiSbL+APZY1vixVZ862rAmbvxO31usDWs3Ltz78TrqPtt0Wu5q94VW49UsjRZi2LvCo
	PErq6loQO7xHwsDcA1URqgHgGiCm1RptgZiMecbpz6J8vrGIz1QLSyhxKsKiZ2350HkMb2+deyk
	u
X-Received: by 2002:a17:90b:3f86:b0:3b4:f983:e52b with SMTP id 98e67ed59e1d1-3b96fac3cc8mr1838727a91.5.1797543512735;
        Thu, 17 Dec 2026 13:38:32 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:38:32 -0800 (PST)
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
Subject: [PATCH v8 18/24] hw/arm/virt: Disable DTB randomness for confidential VMs
Date: Thu, 17 Dec 2026 15:37:51 -0600
Message-ID: <20261217213757.2945959-19-mathieu.poirier@linaro.org>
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

The dtb-randomness feature, which adds random seeds to the DTB, isn't
really compatible with confidential VMs since it randomizes the Realm
Initial Measurement. Enabling it is not an error, but it prevents
attestation. It also isn't useful to a Realm, which doesn't trust host
input.

Currently the feature is automatically enabled, unless the user disables
it on the command-line. Change it to OnOffAuto, and automatically
disable it for confidential VMs, unless the user explicitly enables it.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 docs/system/arm/virt.rst |  9 +++++----
 hw/arm/virt.c            | 43 ++++++++++++++++++++++++++--------------
 include/hw/arm/virt.h    |  2 +-
 3 files changed, 34 insertions(+), 20 deletions(-)

diff --git a/docs/system/arm/virt.rst b/docs/system/arm/virt.rst
index 5f6dd1797862..9882b842ddd5 100644
--- a/docs/system/arm/virt.rst
+++ b/docs/system/arm/virt.rst
@@ -238,10 +238,11 @@ dtb-randomness
   rng-seed and kaslr-seed nodes (in both "/chosen" and
   "/secure-chosen") to use for features like the random number
   generator and address space randomisation. The default is
-  ``on``. You will want to disable it if your trusted boot chain
-  will verify the DTB it is passed, since this option causes the
-  DTB to be non-deterministic. It would be the responsibility of
-  the firmware to come up with a seed and pass it on if it wants to.
+  ``off`` for confidential VMs, and ``on`` otherwise. You will want
+  to disable it if your trusted boot chain will verify the DTB it is
+  passed, since this option causes the DTB to be non-deterministic.
+  It would be the responsibility of the firmware to come up with a
+  seed and pass it on if it wants to.
 
 dtb-kaslr-seed
   A deprecated synonym for dtb-randomness.
diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 9dd89f39a044..9d53ed4d51ca 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -410,6 +410,7 @@ static int gic_fdt_irq_type_spi(const VirtMachineState *vms)
 
 static void create_fdt(VirtMachineState *vms)
 {
+    bool dtb_randomness = true;
     MachineState *ms = MACHINE(vms);
     int nb_numa_nodes = ms->numa_state->num_nodes;
     void *fdt = create_device_tree(&vms->fdt_size);
@@ -419,6 +420,16 @@ static void create_fdt(VirtMachineState *vms)
         exit(1);
     }
 
+    /*
+     * Including random data in the DTB causes random intial measurement on CCA,
+     * so disable it for confidential VMs.
+     */
+    if (vms->dtb_randomness == ON_OFF_AUTO_OFF ||
+        (vms->dtb_randomness == ON_OFF_AUTO_AUTO &&
+         virt_machine_is_confidential(vms))) {
+        dtb_randomness = false;
+    }
+
     ms->fdt = fdt;
 
     /* Header */
@@ -440,13 +451,13 @@ static void create_fdt(VirtMachineState *vms)
 
     /* /chosen must exist for load_dtb to fill in necessary properties later */
     qemu_fdt_add_subnode(fdt, "/chosen");
-    if (vms->dtb_randomness) {
+    if (dtb_randomness) {
         create_randomness(ms, "/chosen");
     }
 
     if (vms->secure) {
         qemu_fdt_add_subnode(fdt, "/secure-chosen");
-        if (vms->dtb_randomness) {
+        if (dtb_randomness) {
             create_randomness(ms, "/secure-chosen");
         }
     }
@@ -3523,18 +3534,21 @@ static void virt_set_virtio_transports(Object *obj, Visitor *v,
     vms->virtio_transports = transports;
 }
 
-static bool virt_get_dtb_randomness(Object *obj, Error **errp)
+static void virt_get_dtb_randomness(Object *obj, Visitor *v, const char *name,
+                                    void *opaque, Error **errp)
 {
     VirtMachineState *vms = VIRT_MACHINE(obj);
+    OnOffAuto dtb_randomness = vms->dtb_randomness;
 
-    return vms->dtb_randomness;
+    visit_type_OnOffAuto(v, name, &dtb_randomness, errp);
 }
 
-static void virt_set_dtb_randomness(Object *obj, bool value, Error **errp)
+static void virt_set_dtb_randomness(Object *obj, Visitor *v, const char *name,
+                                    void *opaque, Error **errp)
 {
     VirtMachineState *vms = VIRT_MACHINE(obj);
 
-    vms->dtb_randomness = value;
+    visit_type_OnOffAuto(v, name, &vms->dtb_randomness, errp);
 }
 
 static char *virt_get_oem_id(Object *obj, Error **errp)
@@ -4352,16 +4366,18 @@ static void virt_machine_class_init(ObjectClass *oc, const void *data)
                                           "Set MSI settings. "
                                           "Valid values are auto, gicv2m, its and off");
 
-    object_class_property_add_bool(oc, "dtb-randomness",
-                                   virt_get_dtb_randomness,
-                                   virt_set_dtb_randomness);
+    object_class_property_add(oc, "dtb-randomness", "OnOffAuto",
+                              &OnOffAuto_type_info,
+                              virt_get_dtb_randomness, virt_set_dtb_randomness,
+                              NULL, NULL);
     object_class_property_set_description(oc, "dtb-randomness",
                                           "Set off to disable passing random or "
                                           "non-deterministic dtb nodes to guest");
 
-    object_class_property_add_bool(oc, "dtb-kaslr-seed",
-                                   virt_get_dtb_randomness,
-                                   virt_set_dtb_randomness);
+    object_class_property_add(oc, "dtb-kaslr-seed", "OnOffAuto",
+                              &OnOffAuto_type_info,
+                              virt_get_dtb_randomness, virt_set_dtb_randomness,
+                              NULL, NULL);
     object_class_property_set_description(oc, "dtb-kaslr-seed",
                                           "Deprecated synonym of dtb-randomness");
 
@@ -4424,9 +4440,6 @@ static void virt_instance_init(Object *obj)
     /* MTE is disabled by default.  */
     vms->mte = false;
 
-    /* Supply kaslr-seed and rng-seed by default */
-    vms->dtb_randomness = true;
-
     vms->irqmap = a15irqmap;
 
     vms->virtio_transports = NUM_VIRTIO_TRANSPORTS;
diff --git a/include/hw/arm/virt.h b/include/hw/arm/virt.h
index 22e66d1a113c..d4c1aa04f664 100644
--- a/include/hw/arm/virt.h
+++ b/include/hw/arm/virt.h
@@ -176,7 +176,7 @@ struct VirtMachineState {
     bool virt;
     bool ras;
     bool mte;
-    bool dtb_randomness;
+    OnOffAuto dtb_randomness;
     bool second_ns_uart_present;
     OnOffAuto acpi;
     VirtGICType gic_version;
-- 
2.53.0

