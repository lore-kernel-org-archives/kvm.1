Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847417;
	b=bLKB2B2x4pNE7mWiz1SyBGTGQpT3F9lw9/3Eh+uZ+EGE6py4I5yVtF9NlI+yJFJHWDoC
	 U/3aiJ9CBdiHyuoGSWZ2Me5yx8V5ztYoYfbwLdrrUu8lVrifylrnYsYbSNNMXzkRY1Vzz
	 wI5U69fRpPWxK8szGgcv7L63Bc6KmBAjOFCzJB70zWOU/q0i/ND3lRfUIwM9QXXCOBplQ
	 oQr12q10qrlwJtXsYe5oLCx3xQRGZW6VWsbfXvbXEKtYfltI1q2sre1hVbPAAcwIYP8wp
	 6GhJKNqjmfbmjCw0heaUVoF5uQiD3Li/6PZFwua/GuvBIQX+9c64GIf/jYf6U3zc1Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2v6GFCmmyVopOT4+6X7oJautrva+0tDipmVQjAHAiYU=;
	b=4gE8IlKoN7j9fUV2oZsuIRjRtyozw4JWUAjAI5T4S+CHD4YJEPjFrUCaoN9deR/G3454
	 JhBwRnBpiVYAsX3wstXMxBB3UsSbpe1kh1ME+3E5cg3xJk6RKnc+bA4inDsnDg3zgjqAs
	 cfBLVXuvAdX8UqTWdZkBB74/CHjc79VtpPkfUyiHUE/6QQPG+/8h5elBxxcXcjdNNV/aJ
	 2u/N+RyrgaE43ZJjoUnfui2qUMPtDWiFLMlF4IutKL4/J9/rJ9xP5PxXpxWggKV7pvTZM
	 6JAvgnaOYmkL5y6tnGP631XYyek8PkzDN2qoc2ctY37nCL/RyEgiQWyXVg9Hk2B0hvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=l4Dzyyvb;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F57606A32F
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5F57606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=l4Dzyyvb
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f06ff94acfso8036545ad.0
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 12:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796847416; x=1797452216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2v6GFCmmyVopOT4+6X7oJautrva+0tDipmVQjAHAiYU=;
        b=l4Dzyyvbd71McQvmMJzz3kkcg0ZMKYzcq14Yml9Vw2PTUDunVxmh+lhdioaOfQz3fh
         ECBRRDPjwxBzt18NRmhQmgfeBnFpb92YkeypYa4Z9COSJbd6D25fMfX4xYWj30JunRll
         vJM042Xf+Ei5O50kYIYJ4V+DBVBMa0hTqclkige3BRlVfza6YkdPg2oKEM4Ql0Tc5Gg7
         wXcRL17+JoOnWtTWgyvSwaLJOZa21jX5DZU2VJGR+yHhjwHOWZGplMgI0g8mBKFEvjAx
         RKBf+I+L8x1EiRR8JyjMiLkCusoXcyyfNQegYQ8VC6Gqbb5AO4vOeXGgFERvE2iGMe4h
         TEwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847416; x=1797452216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2v6GFCmmyVopOT4+6X7oJautrva+0tDipmVQjAHAiYU=;
        b=qZtwEmCs0ZcaKxdkwtNGqEms6P/TnUSj6hj9RfS8Kmn3hLNsbBCv5li6T7uU2CTBaR
         989OAm6e/JTec87aPi/i4BWn4v0tCvzOHf+nUiJtWaWgsdPPgA4yDTFCha8z/PxVbecQ
         +w3o1EJr3NS28/H4RoZUbWd1JPg+K+GzkdVCJgB7HqYkbqK+VvA/D074etOAs+Y8PfxT
         w8AvOn4SfBo7La8qNngZTvcHG67ckcKbHDYjEEZ1MZez4wPZkYnaQ5YjanzcrjR+yYOB
         stAJNVRqHWMsol5PqiVvBN33+jyldI+7ZCmU93F7kmfEFpm/08KGWRTg+j2whYDmShBG
         D5JA==
X-Forwarded-Encrypted: i=1; AL+hErETHPaY9BMDUfmHtLN5xCXk2sfWSHP6JNckdJOv8diAx3J/tfyijHqeW7OoJO6VuBdQN80=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbBLynEvDrh05IdEGrOKl8f8PGTf1GyN5gVBkccEHbm3pDAsN6
	jArj1OyIHBZiYTL5BlbDkVBZtxC+6K8Zz/rKUsnzKvlkAt0rl2bZyn68efgJwz6GOSE=
X-Gm-Gg: AZFdTZcdirlpPnTu9Un01ETOMG3ZmPXWnoykiHLKmOht4/Ny2FUuoS2fQjvyPN94suz
	sCqfin9DqVp6zPaLcrvGBT1rn7nUVL14QTtPVF+5M/D0OqNCrVAQQYhKUakNhB6/TJZNu6FR/Uz
	4+OMzb5NEsOKtS9eU5h8jSNI9QAX068yJLUr27pwWNFRpF1fe/Fzp7bhoqT/wG7/eJSJiaJcI/s
	q2V3FaDtI8Xr4gpKY44nkwnXOUcEcknHZ7R81CVoUTlehIeDtytQLSVMYzr5TsfFe5YVQdprqdT
	W0gEeqim9Pz+hd6fqb3rdP0Ty1vm7R1p1VvhxXkzn5M2njUSdK+AOBE4DZE0oXhHHLx0HEAW761
	uyhaaubSGhAxt25BPGKTUEO8i2lr9Xq3U33xxpMRgkPEp+unAK0iAC9lFt8tGGKZ0I4svN0e7hi
	bBO7YWaQseShItAb4DGmOz3AyLA5Ko2OlAIuzXDGchU7894PS+U2mYNcW2zMoiEsV/Dypv7vfuf
	xKr/YVT1NTU+yokVDLtSOcKzP3cnNsBsbB6yp08BTwWmEmILYkuXDb8ySIuq1eC/uoA8x6PFp0h
	/91Kb9OSWp6r301d46RpN5uJ3xmBDq1/f0LjbWEtSouRYvgoyZZkURlc8UCJBqKiPPtL6wGv5r7
	a
X-Received: by 2002:a17:903:8cc:b0:2f3:ca00:8b22 with SMTP id d9443c01a7336-2f42c5586a1mr35435935ad.65.1796847415964;
        Wed, 09 Dec 2026 12:16:55 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:16:55 -0800 (PST)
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
Subject: [PATCH v7 18/24] hw/arm/virt: Disable DTB randomness for confidential VMs
Date: Wed,  9 Dec 2026 14:16:21 -0600
Message-ID: <20261209201627.358877-19-mathieu.poirier@linaro.org>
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

