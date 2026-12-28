Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461180;
	b=QBOdl08uy1n+PeQNIPyayTxbwkUhL9OjG5JUNvhFvv67kD4jXuKJ8iGuOZE8RETKPOtP
	 jM5+BD4te1Tj7X9QP28MRjzWNYXLbuWYbfITKIR6lWCAvXyFvdtlCJ3yxfz0AYMOt7qXc
	 PVVufD4w6DtrmmBm0zIGjHj/ycghbQw2TNr+aNPPcf1NdFS7BJMZqFBPreL487yqkn7P1
	 6kz6SDIMTacY4bzPGPhVMHRrcnSNCbZNgwfc/5MYo4MQC1Wh2qex4yPQtCA2r36hCRot9
	 o8mAgn1hvas5toMVicoehe1I5BnJepyK1T6uE46nB1wCOj/o1uHLqBctXeUTrXAx2PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dsw8gCfcGjtwNvrVCiU3O2yyitX5YbjbzJBJoI1eigk=;
	b=d9XihkOtHmwUkZ+Uz7XvpqC727JLTFm4VpNZztmBI8lKxunfoamstMqVkkjaHUsFDvwN
	 wSUmg+2FMTogYR/ZWVUcS5ZfD8VJZjco7lPUTUT2O7FclQFWjfbo84q2aE1Q66Knmx5HE
	 IJJsB7GyLE0Q5CVsi7n4p9Ys5U9WMgjqcuU123c+tLWkh/7fS9DYpWUIt00rOC2c4VPVl
	 Y1MASbk5nGta5yK+VoQIAijR5+3yqPv9wf4vmAkuQuqqB4V1lXjKO58V4zVtlaJDuriyC
	 8hr2fj4YrKJrRgg8mAfESTnSOQA/688yKdO8rLaNAa40JJiFjOWqZ5fFpiaKnqt8IIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lZXSa6Xu;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22CE9606A31F
	for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 12:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22CE9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lZXSa6Xu
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso4262885e9.0
        for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 04:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798461178; x=1799065978; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dsw8gCfcGjtwNvrVCiU3O2yyitX5YbjbzJBJoI1eigk=;
        b=lZXSa6XuUL+sR0h31Ex6ewK0UuiU29S/qZmUXKG7Xq9GdKhWhzreYU3xcLORBb0KfC
         3ZY142cSDj6X1uDOdTdmq+eY7fU4DRsXK4Sr5vpc8Ki+IENP5OejnXcWDp0P8fosqoLu
         7XlUPAfAjgS7J+bWhOn0SzlClmffKwa89aQiijqFnfV8l4hlu8bzHVKdV8nzWpptE3Yy
         MZFjgKROuoegS8+0qpzk/lSPLc+lSF11XIIk/C2XOl00WgeADgZQT7NgSyYQBCqcos6X
         7bilXdopLMmbXZnGOdmySMgBuSNszQT/80SviGrvaC9/EZ+17JAfum4qEe7G5KGRUcFG
         +h2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798461178; x=1799065978;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dsw8gCfcGjtwNvrVCiU3O2yyitX5YbjbzJBJoI1eigk=;
        b=OZvcGobDUpxghD94bevk9ydRIwvgcJji1cvdgKoOB9rwRws4kEKPyWRyr86xieFgri
         eqW87jdZnCkugAOf72FnOvgVSG0+wdfHYYamQ2U1ug+0w/Uyv0Qd33vSxdiL7jVQjUkb
         SYoLP1UMvpQIwXj7+TLiwMwke7KYbOsVF/xb5yXvC7jFo+q5CjT2V377xiKOS5B5Q1Vw
         9Hv1hVe7Ao5Fs3lOWfGX7uMdZA4H+MN2hwAXGuC+56Lsmwif04BSu75f0eHnN5mI4MPU
         33FDLi4q8FfyX/o5Mo96uIL0HPJu/o1HCmAyxkb1YK9ei8Mjil+BgtSfUo+wl7wub6nS
         iyIw==
X-Forwarded-Encrypted: i=1; AL+hErGyEmsu2QrarVuTVXkLJq228kXjcUwjj9gVON+kGF7jSCG87zEAMtYLKDujDU6knrv4i0E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGunGXvK1NUV6veorTEAXSqNXZxk6yExNs7UV3VreUv1+YmPM1T
	l63706oFSuledORP1hduEoskkaoV3G3J+w4MKDyK73XIjlSyqYGLWqmq
X-Gm-Gg: AZFdTZfrbG4DxARnWPY2HQk7g9geLqH1FG0gujILm8XOOIldMSeKRuuv45ssLIy5pW3
	2QkZW8K0gcyj6QzhOm3WcZWPqx5dz9Cb61aleQZYYu40T4uQpF6xfyfuC+yFELHz2MXUZiQrPv7
	Ln4tAvnE5cqAsTzxRSj3tb4gwyU+vLNyz00vYtopw27pnwBQsd30YSvEBmVwq0L1zdaJS/EYbYS
	DYlokcADxIutaiXsnOVelv3QLxsVcLotDovL5SreSPu9Isy+NHr5sKLl035MF2S6+EuBkd0Qgs3
	HynWm64rQKa6cgffpNS/Z4T2EdPp7JQsYlJLX2oN+yGJvNEhEZh/nhQxkyDPcH6SAQ49Kp9Vrha
	5R3NbgncFSfCta/CNtJw6ZS9bAvsHIrsG3b8i/eHO9BiYGk/VleucXk8juyCOuaFNJVs2DOFOZZ
	AX+bCaO1QBDEWdQYI+R/NhzTtMmVb+OrsDJ15YPby2bq5x65uo9qmobbxLd3VznNvzB4aBHlBSh
	vLoQWDs4P8wUnf7uH+UNCrdp6PMg9Pu26MWzmMy3KG/QjtDHazPPUAWbigunuk2MEATe5rQIbGc
	iyO9iyBGMCV+yMvadc7mZzuyJ3MR9iIqZ9z8IZgbP4uTjU9B9iOZ5XBwT8nvq8vt7A24Jf/8r4T
	Xs64xB3jJZ1nizDMRO/CAefriFlNl+K6HEpx0
X-Received: by 2002:a05:600c:3d90:b0:4bf:3937:aa3 with SMTP id 5b1f17b1804b1-4bf39370cc4mr24430135e9.13.1798461178420;
        Mon, 28 Dec 2026 04:32:58 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.13.2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm299542675e9.9.2026.12.28.04.32.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:32:57 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: Peter Maydell <peter.maydell@linaro.org>,
	qemu-arm@nongnu.org
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Eric Auger <eric.auger@redhat.com>,
	Marc Zyngier <maz@kernel.org>,
	Mohamed Mediouni <mohamed@unpredictable.fr>,
	Khushit Shah <khushit.shah@nutanix.com>,
	Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	qemu-devel@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v4 2/3] hw/arm/virt: Add a vhe option
Date: Mon, 28 Dec 2026 17:32:42 +0500
Message-ID: <20261228123243.560011-3-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228123243.560011-1-haseebashraf091@gmail.com>
References: <20261228123243.560011-1-haseebashraf091@gmail.com>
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

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

Add a tristate vhe machine option, next to virtualization, and pass
it to the CPUs.  vhe=off gives a guest hypervisor an nVHE-only EL2
(for instance Xen under KVM), vhe=on requires FEAT_VHE, and the
default vhe=auto keeps the current behaviour, so no compat property
is needed.  Setting on or off without virtualization=on is rejected.

The EL2 mode is a property of the virtual machine for HVF, which has
to know it before the vCPUs are created, so it is a machine option
like virtualization rather than a user-visible CPU property.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
v4:
 - The machine option is now a tristate, default auto (Mohamed).
 - Document that auto does not detect what the guest needs.
 - on/off without virtualization=on is rejected instead of ignored.
 - Accelerator checks moved to the CPU (previous patch).

 docs/system/arm/virt.rst | 21 +++++++++++++++++++
 hw/arm/virt.c            | 44 ++++++++++++++++++++++++++++++++++++++++
 include/hw/arm/virt.h    |  1 +
 3 files changed, 66 insertions(+)

diff --git a/docs/system/arm/virt.rst b/docs/system/arm/virt.rst
index 5f6dd1797862..c3672dd729f1 100644
--- a/docs/system/arm/virt.rst
+++ b/docs/system/arm/virt.rst
@@ -116,6 +116,27 @@ virtualization
   Set ``on``/``off`` to enable/disable emulating a guest CPU which implements the
   Arm Virtualization Extensions. The default is ``off``.
 
+vhe
+  Select whether a guest hypervisor can use the Arm Virtualization Host
+  Extensions (``FEAT_VHE``) when ``virtualization`` is ``on``. Valid values are:
+
+  ``auto``
+    Use whatever EL2 the CPU model and accelerator provide by default. This is
+    the default. QEMU does not detect which mode the guest hypervisor needs:
+
+    - with KVM, EL2 is VHE-only, so guest hypervisors which only support nVHE,
+      such as Xen, do not boot; use ``vhe=off`` for them
+    - with TCG, it depends on the CPU model; with ``-cpu max`` the guest can
+      use either mode
+    - with HVF, EL2 is currently nVHE-only
+  ``off``
+    Hide ``FEAT_VHE`` so that EL2 is nVHE-only (``HCR_EL2.E2H`` is RES0). With
+    KVM this requires a host kernel which supports ``KVM_CAP_ARM_EL2_E2H0``.
+    Requires ``virtualization`` to be ``on``.
+  ``on``
+    Require ``FEAT_VHE``, and fail if the CPU model or accelerator does not
+    provide it. Requires ``virtualization`` to be ``on``.
+
 mte
   Set ``on``/``off`` to enable/disable emulating a guest CPU which implements the
   Arm Memory Tagging Extensions. The default is ``off``.
diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 0b11f7e328cd..0a159f4d59c0 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -3025,6 +3025,12 @@ static void machvirt_init(MachineState *machine)
         exit(1);
     }
 
+    if (vms->vhe != ON_OFF_AUTO_AUTO && !vms->virt) {
+        error_report("mach-virt: vhe=%s requires virtualization=on",
+                     OnOffAuto_str(vms->vhe));
+        exit(1);
+    }
+
     if (vms->mte && hvf_enabled()) {
         error_report("mach-virt: %s does not support providing "
                      "MTE to the guest CPU",
@@ -3069,6 +3075,16 @@ static void machvirt_init(MachineState *machine)
             object_property_set_bool(cpuobj, "has_el2", false, NULL);
         }
 
+        if (vms->vhe != ON_OFF_AUTO_AUTO) {
+            if (!object_property_find(cpuobj, "x-vhe")) {
+                error_report("mach-virt: CPU type %s does not support vhe=%s",
+                             machine->cpu_type, OnOffAuto_str(vms->vhe));
+                exit(1);
+            }
+            object_property_set_str(cpuobj, "x-vhe", OnOffAuto_str(vms->vhe),
+                                    &error_abort);
+        }
+
         if (vmc->no_kvm_steal_time &&
             object_property_find(cpuobj, "kvm-steal-time")) {
             object_property_set_bool(cpuobj, "kvm-steal-time", false, NULL);
@@ -3592,6 +3608,20 @@ static void virt_set_acpi(Object *obj, int value, Error **errp)
     vms->acpi = value;
 }
 
+static int virt_get_vhe(Object *obj, Error **errp)
+{
+    VirtMachineState *vms = VIRT_MACHINE(obj);
+
+    return vms->vhe;
+}
+
+static void virt_set_vhe(Object *obj, int value, Error **errp)
+{
+    VirtMachineState *vms = VIRT_MACHINE(obj);
+
+    vms->vhe = value;
+}
+
 static bool virt_get_ras(Object *obj, Error **errp)
 {
     VirtMachineState *vms = VIRT_MACHINE(obj);
@@ -4235,6 +4265,17 @@ static void virt_machine_class_init(ObjectClass *oc, const void *data)
                                           "guest CPU which implements the ARM "
                                           "Virtualization Extensions");
 
+    object_class_property_add_enum(oc, "vhe", "OnOffAuto",
+                                   &OnOffAuto_type_info, virt_get_vhe,
+                                   virt_set_vhe);
+    object_class_property_set_description(oc, "vhe",
+                                          "Set on/off to require/hide the "
+                                          "ARM Virtualization Host Extensions "
+                                          "for a guest hypervisor (requires "
+                                          "virtualization=on), or auto for the "
+                                          "CPU model and accelerator default "
+                                          "(the guest is not checked)");
+
     object_class_property_add_bool(oc, "highmem", virt_get_highmem,
                                    virt_set_highmem);
     object_class_property_set_description(oc, "highmem",
@@ -4375,6 +4416,9 @@ static void virt_instance_init(Object *obj)
     /* EL2 is also disabled by default, for similar reasons */
     vms->virt = false;
 
+    /* Keep the VHE default of the CPU model and accelerator */
+    vms->vhe = ON_OFF_AUTO_AUTO;
+
     /* High memory is enabled by default */
     vms->highmem = true;
     vms->highmem_compact = !vmc->no_highmem_compact;
diff --git a/include/hw/arm/virt.h b/include/hw/arm/virt.h
index 22e66d1a113c..e8c0d9ec2194 100644
--- a/include/hw/arm/virt.h
+++ b/include/hw/arm/virt.h
@@ -174,6 +174,7 @@ struct VirtMachineState {
     bool highmem_redists;
     bool tcg_its;
     bool virt;
+    OnOffAuto vhe;
     bool ras;
     bool mte;
     bool dtb_randomness;
-- 
2.47.3

