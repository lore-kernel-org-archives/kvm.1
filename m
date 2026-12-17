Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543517;
	b=1yaX8IT9y0D4N3ZRM9GoxPB2K8YoJ9otpNnVd8feUfuVOy1r2Ljrv87iIp5cWKPPfKeu
	 P32yV97xoY7QETgJQVP4SHObANgEoKItAjxzL/jAgeQ3s8OZ+fAj6VOGjfOQczPMMQsAD
	 gSOdfnod8n1wQ5weDB3D1wjIdj0VK434YTGHyC9/qQp+QtbwTrAT0xT75dU1aGd7GlJvP
	 1wsij+Zd7mewZ/Vyq7TJwMrrWA7Knwk2LJ2RyGUNxgk7i9qwyTdUPA0BA0GeM/+Urv02E
	 AQZaauzcK3sg2mp0TfBdRr6D+zNirv/G7FWO9PwtmbGWasNL05g2SYrGAW7+luzFaSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h5Uqi6g/D0f15AV2QVQ/dcG50oz8u/1r9m7QJ4cPsVg=;
	b=3cN0bB4VNiXYti4DMtzb5YWLsHSmRPuXmvZk5S70n+YZY/wUopcFXlx3Gs7xiC2o6ZnG
	 JtzZ0iFwRmyP0vLe2RbReSlMj/Q8YdWG1Xuqs1P38JxnhiIBI0U2Vw2vIHT4y6+MyTUsX
	 WeVIO8yVkR9BlV0FAvt4h8d853wck68Z4IVS+Ye0ZZIRBAGaMxJlKUkcPHLM69ZbF1ap1
	 PqaXpd3Z0fhTueohfIrjkCvbarUMUohhSdR+i7Vif3dCDPV+O5u1tusUziXI73QBhaTQ6
	 jeNX6KV/Imm9RghBVeG3nTkMpVj4BFq5r5oGShQJldiut8Ib3cIVFRGydWU6EmTB/NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OosnFz9A;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 160DD606A31D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 160DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OosnFz9A
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce3ecf37de5so933958a12.1
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797543516; x=1798148316; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h5Uqi6g/D0f15AV2QVQ/dcG50oz8u/1r9m7QJ4cPsVg=;
        b=OosnFz9AEMlLy0Anhp9zSSa4wpwvVOpCdYrPwh2draSQ06Y2bdBqB1+xQJntduoeXM
         c/PXGnt4D5M6rGiTJsDZyBZmRsgJkU+h02jyGYy1BUfGnMDcZ1Kq+aAV5sifHTEPWF7o
         cPphfpeO3uMo+wSDg94EB7UmC0t1AO+tkTYa+VNq678uJDdreQgmUb9RK3uIijH9Fkzk
         w1/ICJh52YJMpYbafBh11ea9PyUNOAe1b+N6zt7eWOwDDWP6UXV9roa/opr5pnBEW8qK
         nnOeD/viYpOfbDemvz592+tKCyzcStd6V9ytCJt9jiSDTxWWK6Hdo3eVFiXsGe1WHDdl
         YVWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543516; x=1798148316;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h5Uqi6g/D0f15AV2QVQ/dcG50oz8u/1r9m7QJ4cPsVg=;
        b=otU11D203fhkjk1XBo1WrZd/oVrhuaQth8V3WDaBWb+5QbGzdUcsUT3pTZiH/04zlr
         sAMo8oNJJ3qO3Z75s7LOR6ynCGJpGa8dKo4z3PMBcEDfq3I9Ew7qhVzLD01z0ojutma8
         XH4rimFBWUm8krFcLwyb+S08et/qOQR2pRVrozpU8sJIxgFKfmv/39BjVrHaAGqDkN0M
         cfIPIZPtQjCKZGotG4ofwiFRVIib4yEAclphEfwMuLFxIYCbJ7LCRCSrIZvNW6h0jVUu
         5woiFP2v8U0gO+eBUnluUeRCAhIOqsVp8+LzC6hU0z43XbaG6FRtk5hZQJiSjt5u5pRs
         txsg==
X-Forwarded-Encrypted: i=1; AL+hErG2NtUdO4IKRs3Xuaz3XmCGcMZRKJ1P8evSRKmNCBZ1VMU+fPbaO9hR1vL4Yr+myIL3psc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwqrJ9/cJVbTjwxjmHe60rkf0zjAMRP8/HcwEBpktEHbOo6+mP
	dIB6B+fcF85WHi78G3aVQsRPPlzhNtycboIfAfr8nZa0eNKX4J4IbOXyTIlyceOpGvg=
X-Gm-Gg: AZFdTZeuKtl//pHC7ztySPnAu+P6hri/z8xT1HhDEj6YMtA9jY2CXC1NtAcx6fUuKy2
	Frx88qojEAIAK+iR9klwPXFDI8MtWfHdGOkzbwWt38iY2RRAfLPoRLYzMSTK8wtrk8Y06Ct/hVn
	L2KelVUajeidCUABvopafAzFVyZynhr/776ryZIor3Msj7Q8gpkTwwlNbW/iXympfkyGCiyHt1f
	6FDd5rvuRIEYJTIKK58kgqFfLSgxd3ZUGd4wYgnrlSB2N0Hiw8uBlzJSDeqovQitjHCJnAjUGQc
	97NOqemOzX7fT5mE84hB6hS7eKDcUxBFhGPnDUj2n6D2wYxp5G4IHy1SpHGO+UMF64ClCERHZE9
	XKK4KUynNBr2wE9pjJz+/r+fS9qlibJg5SXEA/nMm8PNSBABdLNqjE8nK/LTm/pPaD/hZXEqb+r
	MOOF2IyYgAhEkm+OWpNxTqLmoNmXJXMRgw9FQ+se3+mEIZEsEdLVxVLhWipcKlt7E7Unldrd4Xo
	NXHIjEXRDv07c7HcC+82+pbCUHoQm+JJlI6c/1khWr0R/j6BeheEJxtnnfWuSVdrhXc5WfJ0/Id
	1adDdiiZifXDrTSKUVV8/Zy43L42WJCCoPCTFeaUm8URukriZgo4T4CETMiQLxDWTPrAuQWHsh2
	F
X-Received: by 2002:a17:90b:254e:b0:3b8:95c9:c467 with SMTP id 98e67ed59e1d1-3b96ffa5e3cmr2207088a91.42.1797543516321;
        Thu, 17 Dec 2026 13:38:36 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:38:35 -0800 (PST)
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
Subject: [PATCH v8 20/24] hw/arm/virt: Use RAM instead of flash for confidential guest firmware
Date: Thu, 17 Dec 2026 15:37:53 -0600
Message-ID: <20261217213757.2945959-21-mathieu.poirier@linaro.org>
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

Use RAM instead of flash to store firmware image and boot information,
including UEFI variables.  That way the firmware can be measured and
included in the Realm's initial measurements.  It also prevents
variable stored in flash and modified as part of the boot process to
be leaked outside the Realm.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 hw/arm/boot.c         | 37 +++++++++++++++++++++++++--
 hw/arm/virt.c         | 58 +++++++++++++++++++++++++++++++++++++++++++
 include/hw/arm/boot.h |  9 +++++++
 3 files changed, 102 insertions(+), 2 deletions(-)

diff --git a/hw/arm/boot.c b/hw/arm/boot.c
index 9b7553dde5e1..1e8efada209f 100644
--- a/hw/arm/boot.c
+++ b/hw/arm/boot.c
@@ -1112,7 +1112,36 @@ static void arm_setup_direct_kernel_boot(ARMCPU *cpu,
     }
 }
 
-static void arm_setup_firmware_boot(ARMCPU *cpu, struct arm_boot_info *info)
+static void arm_setup_confidential_firmware_boot(ARMCPU *cpu,
+                                                 struct arm_boot_info *info,
+                                                 const char *firmware_filename)
+{
+    ssize_t fw_size;
+    const char *fname;
+    AddressSpace *as = arm_boot_address_space(cpu, info);
+
+    fname = qemu_find_file(QEMU_FILE_TYPE_BIOS, firmware_filename);
+    if (!fname) {
+        error_report("Could not find firmware image '%s'", firmware_filename);
+        exit(1);
+    }
+
+    /*
+     * Load the firmware image in the Realm's address space.  Mapping of the
+     * firmware area in the Realm's address space is done in function
+     * virt_confidential_firmware_init().
+     */
+    fw_size = load_image_targphys_as(firmware_filename,
+                                     info->firmware_base,
+                                     info->firmware_max_size, as, NULL);
+    if (fw_size <= 0) {
+        error_report("could not load firmware '%s'", firmware_filename);
+        exit(1);
+    }
+}
+
+static void arm_setup_firmware_boot(ARMCPU *cpu, struct arm_boot_info *info,
+                                    const char *firmware_filename)
 {
     /* Set up for booting firmware (which might load a kernel via fw_cfg) */
 
@@ -1168,6 +1197,10 @@ static void arm_setup_firmware_boot(ARMCPU *cpu, struct arm_boot_info *info)
         }
     }
 
+    if (info->confidential) {
+        arm_setup_confidential_firmware_boot(cpu, info, firmware_filename);
+    }
+
     /*
      * We will start from address 0 (typically a boot ROM image) in the
      * same way as hardware. Leave env->boot_info NULL, so that
@@ -1212,7 +1245,7 @@ void arm_load_kernel(ARMCPU *cpu, MachineState *ms, struct arm_boot_info *info)
 
     /* Load the kernel.  */
     if (!info->kernel_filename || info->firmware_loaded) {
-        arm_setup_firmware_boot(cpu, info);
+        arm_setup_firmware_boot(cpu, info, ms->firmware);
     } else {
         arm_setup_direct_kernel_boot(cpu, info);
     }
diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index f1ca233a1566..dbb5d2d6fc0c 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -1832,6 +1832,16 @@ static PFlashCFI01 *virt_flash_create1(VirtMachineState *vms,
 
 static void virt_flash_create(VirtMachineState *vms)
 {
+    /*
+     * For Realms, the firmware image is placed directly in the guest's
+     * RAM area.  The association between the final location in the
+     * guest's RAM and the system memory is done in function
+     * virt_confidential_firmware_init().
+     */
+    if (virt_machine_is_confidential(vms)) {
+        return;
+    }
+
     vms->flash[0] = virt_flash_create1(vms, "virt.flash0", "pflash0");
     vms->flash[1] = virt_flash_create1(vms, "virt.flash1", "pflash1");
 }
@@ -1882,6 +1892,16 @@ static void virt_flash_fdt(VirtMachineState *vms,
     MachineState *ms = MACHINE(vms);
     char *nodename;
 
+    /*
+     * For Realms the firmware images are stored in the guest's address
+     * space.  As such there is no need for flash configuration in the FDT.
+     * See function virt_confidential_firmware_init() and
+     * arm_setup_confidential_firmware_boot() for details.
+     */
+    if (virt_machine_is_confidential(vms)) {
+        return;
+    }
+
     if (sysmem == secure_sysmem) {
         /* Report both flash devices as a single node in the DT */
         nodename = g_strdup_printf("/flash@%" PRIx64, flashbase);
@@ -1917,6 +1937,32 @@ static void virt_flash_fdt(VirtMachineState *vms,
     }
 }
 
+static bool virt_confidential_firmware_init(VirtMachineState *vms,
+                                            MemoryRegion *sysmem)
+{
+    MemoryRegion *fw_ram;
+    hwaddr fw_base = vms->memmap[VIRT_FLASH].base;
+    hwaddr fw_size = vms->memmap[VIRT_FLASH].size;
+
+    if (!MACHINE(vms)->firmware) {
+        return false;
+    }
+
+    assert(machine_require_guest_memfd_private(MACHINE(vms)));
+
+    fw_ram = g_new(MemoryRegion, 1);
+    memory_region_init_ram_guest_memfd_private(fw_ram, NULL, "fw_ram", fw_size,
+                                               &error_fatal);
+    /*
+     * Map the guest's firmware image directly in its address space.
+     * Copying of the firmware image itself is done in function
+     * arm_setup_confidential_firmware_boot().
+     */
+    memory_region_add_subregion(sysmem, fw_base, fw_ram);
+
+    return true;
+}
+
 static bool virt_firmware_init(VirtMachineState *vms,
                                MemoryRegion *sysmem,
                                MemoryRegion *secure_sysmem)
@@ -1925,6 +1971,15 @@ static bool virt_firmware_init(VirtMachineState *vms,
     const char *bios_name;
     BlockBackend *pflash_blk0;
 
+    /*
+     * For a confidential VM, the firmware image and any boot information,
+     * including EFI variables, are stored in RAM in order to be measurable and
+     * private. Create a RAM region and load the firmware image there.
+     */
+    if (virt_machine_is_confidential(vms)) {
+        return virt_confidential_firmware_init(vms, sysmem);
+    }
+
     /* Map legacy -drive if=pflash to machine properties */
     for (i = 0; i < ARRAY_SIZE(vms->flash); i++) {
         pflash_cfi01_legacy_drive(vms->flash[i],
@@ -3289,7 +3344,10 @@ static void machvirt_init(MachineState *machine)
     vms->bootinfo.get_dtb = machvirt_dtb;
     vms->bootinfo.skip_dtb_autoload = true;
     vms->bootinfo.firmware_loaded = firmware_loaded;
+    vms->bootinfo.firmware_base = vms->memmap[VIRT_FLASH].base;
+    vms->bootinfo.firmware_max_size = vms->memmap[VIRT_FLASH].size;
     vms->bootinfo.psci_conduit = vms->psci_conduit;
+    vms->bootinfo.confidential = virt_machine_is_confidential(vms);
     arm_load_kernel(ARM_CPU(first_cpu), machine, &vms->bootinfo);
 
     vms->machine_done.notify = virt_machine_done;
diff --git a/include/hw/arm/boot.h b/include/hw/arm/boot.h
index 94386fdbea6c..fe7e14e94651 100644
--- a/include/hw/arm/boot.h
+++ b/include/hw/arm/boot.h
@@ -113,6 +113,10 @@ struct arm_boot_info {
      */
     bool firmware_loaded;
 
+    /* Used when loading firmware into RAM */
+    hwaddr firmware_base;
+    hwaddr firmware_max_size;
+
     /* Address at which board specific loader/setup code exists. If enabled,
      * this code-blob will run before anything else. It must return to the
      * caller via the link register. There is no stack set up. Enabled by
@@ -136,6 +140,11 @@ struct arm_boot_info {
 
     /* CPU having load the kernel and that should be the first to boot.  */
     ARMCPU *primary_cpu;
+
+    /*
+     * Confidential guest boot loads everything into RAM so it can be measured.
+     */
+    bool confidential;
 };
 
 /**
-- 
2.53.0

