Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847420;
	b=yYq9MSKyH2sCHV6EaHiEK9/nn6L3HxcN5cFvZp9TUNhBmGS5m4j48tirJxyLA9Q2KmKR
	 RGNlbsdm3+gEa+9cejsubQpumt5ACdj9PzQtdL8RCS8+7ItxioHsO2HJQgVCn2r+13sLo
	 IIYqp2UxteRI/3QRZ9mdZZDeVHypL3lNULme34kKIpE+Tu/yn/0u3mNdV25sOkkA5F/3d
	 iYMyIL4SzkPZPIA672m3Wz7hUDKSG+FGS9fAd3Aw+LxB3Yi+kdO5UbBrL9hoh5zkfzuCp
	 5qrlezFOK48OXDiPLlwyzD26lxzCkBo5nND6e0hBzaMbMfb3uh0M4jxnQ2ZIDd0uqNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h5Uqi6g/D0f15AV2QVQ/dcG50oz8u/1r9m7QJ4cPsVg=;
	b=IoDT6+sy+K1ulXfXyaFZszY6j1DUnLDGSfjmIVyyAMGV3yWEqAguFceKdwfS1p4/wF4i
	 wPkjpQyDC3mIp4wHCNJL1EGOIgauhnuQWZm5AK1QsZl3e4phJbEaCWa64qJcLRF1UY+Sm
	 fjX6Z754BCLtqSsGnoSzorhQAkO1JSR7f/bOde1EWdwcqWC/QItIDDXyINw9T7oGpX4YC
	 l0ETxbtTlXC6jwIMliMBDOJN/Tweb3u4UQXpArxFpTCTUK8acag2Fsjgs2yEBhI/lO5sr
	 rjc3wz6c6Jb3pM6YBcDgZzZeLf1/X5uRxsLdcs5OQVqwciseJC7rHIdSFN0B+1MoUkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HgXifUz8;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E46606A323
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9E46606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HgXifUz8
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f03920c477so9427435ad.2
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 12:16:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796847419; x=1797452219; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h5Uqi6g/D0f15AV2QVQ/dcG50oz8u/1r9m7QJ4cPsVg=;
        b=HgXifUz8+HzkEym2EXFvzhnevpn9tPxUmDd0LM+dXGf4N01jcNUhtXIQbNQBhfvCV4
         lxiZQr96zQsdlae/107sAAcGLloi2cWFs7oyj0qRjGW97UNZ8b/3EOUx+qOkZyE5G+hx
         gKOc/JPEXIuLNOjIa+byCj9v5tRPv45JYUIlE9S/a0eeuv+t2hkZ6nxiL/5eOil5wNuc
         17hnXcslo/wEwTaCjr/Ws5PF+e1IB+IQjjczuUd9HEaAjFmOP4SQ/7FvAabwLLK8VCam
         ibCIdVBwnpoulWRlxsXoBhdLokMMcvHBrfaqRMfGQl0h3slxZ6kGnM0Gy2G5/oUy7Fbk
         uSJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847419; x=1797452219;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h5Uqi6g/D0f15AV2QVQ/dcG50oz8u/1r9m7QJ4cPsVg=;
        b=trIWa4pYJagnvM1fiySEsbuhNeKFtec+ZAByJpXi/4xauafs4FekFtqNqdSJPH3wn9
         cVq+rT0wbGT47vWX/iRXkRhAU9AZ3mJRj+jgKRtDyQGQbIOpBbq83PrNdjVJXrqnq30A
         nk81naaptW314H+xZ4bahGWyCinA8Qhe2nrZkg3w8U2Ba5PZTkwGXyn+KWJHoHXkXMul
         Axx1yuS7hyvjWHOVVt1tuJgVmKlf3KHxFdRCUdJDsE7T2mztlqv7N7vDpnMMHwWQGGq1
         hEgNckKHyjUqafGyKO/cJnyAqWYpNJl18VYivk+39wDbWuDnbPHombeZPd7IRrr4Unq2
         YX/g==
X-Forwarded-Encrypted: i=1; AL+hErG/lEmJbGsASiZThN1SzRQzeqLkpKfMmcapR8KsMY50g8L7ZCB1hzptWFPjmtZP/Amz3+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFz9uOm9EjidYkKWyce/lsv9YWbSB+PfWBtK8CkzbFRwgvgKaRL
	iJ3Mq2HOtFeSTsBUEYlYqOxtMMQ5/0p6Lvx2pEL/oKbg6dk79AKcR1gije04TP/WC9Y=
X-Gm-Gg: AZFdTZcRF5LJ86yoVB84Hr2JxXPVcs7E4hkHrov7hS8LT1CzFw9/UqUvx9V99NTiaRb
	QPJIajMaFBKY4zd+ByrsJ+0YVdgxDiyychM+kdCw4nLCayJHhcnY+8ScQN85xj2u6nJDpzk2weL
	8dJWOdo4YryE2KTiDbxfB3lEkZ277fk9I6W30nSsOY912U2nRhMOBqBiHyosQXRIJxj9dTsdDqL
	l76WvlbrcEt7/ge2oJoamC7l2hVd/G76w+F9YdvbPLtxEfNiBP8I6EICCVmE5eoB3wnqRrtPI6m
	jMrmPKWt+nbMmoIz32MERhwU42eI2tCnbb5bcweBr8lQC0IQjHA/ZJBFSGDoefyAxb2EM0ecMZW
	Mlx+TiNIZf8HQP4UB3UE+TZLkVJ19rD2QH83MHu6/tLaK30ZoupRnHABGC3M2Ol76qrsHCAsxZA
	zZW1b2L8MBe7m1WHGmvR5JnrQmRJoJ1Vlq9meTAz7PhUh73M7on7ebHmKGR0fZsG1qudzWKyTI9
	iZzUr7Ipx5xrlRX1RKKPfgaCD4hmoujVSW8J6VOTkeiY4ZE/9l+tQ9vN3G0HoSNcSvk8YZ0FMzf
	EcGPaSlY3Gp+EQyBDdiJ7Dbd5gzMW8HXc1N7igqodavyiWLrd+91krE=
X-Received: by 2002:a17:902:da86:b0:2f0:39c6:8ec8 with SMTP id d9443c01a7336-2f42c34fc9amr42532125ad.2.1796847418740;
        Wed, 09 Dec 2026 12:16:58 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:16:58 -0800 (PST)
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
Subject: [PATCH v7 20/24] hw/arm/virt: Use RAM instead of flash for confidential guest firmware
Date: Wed,  9 Dec 2026 14:16:23 -0600
Message-ID: <20261209201627.358877-21-mathieu.poirier@linaro.org>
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

