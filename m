Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847413;
	b=1D7+sy6tzPxLzZPGdILRH0Fu/z+qp1UxOOwMn8iUoxkHwG8Vct3vRIcfwGmpjERsMtoi
	 JFPLVMx5rLnJM9A1ilwCeDgIu27xwRt07LoR23064Ulg6W4Bc6/QrezxeC/rqvZdQPvVS
	 Kwqjh1YG3t4VWdr6x+RTX1tc5qZC9KsBxPGE+7uoCil7FKW7/8pHr8E+FGbV38loCsfUB
	 KUQpWZ4d7d0JQibldHYaEP1Bemblbcoylz+Md3mJ8iXQCbvgGEGQA3thR0VU4VBJ22yHO
	 1fHTpIq0zBzCSY9Uo7DxI+sfZajJedkx/SNEwkxgJYOEVJ14tccFQp4z08NUQ7Ch8wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=i9nhvaLoCHlCTOlMzemv0u9BHztHblZnwWmHlsR6Hmc=;
	b=0njJo8b8ZqijxcWY+2AA5BgY5aDuluRmWpBSR1iqgmnERSkJ1zctSRH34TZ8kXbZ3yVb
	 cbfk8qOqjPvBIUbcjprKS2MMvLhhIuVEtpNRJPH6QqVDGVjAC4Q5zjMZVYVE/vfj83Gyb
	 l1fV9+r1Ug40H7HSaOTu5/JXpL7dCIn0Gl1kfjO4rauvoqMwEcpQCRMzSUQzC1IK4chKL
	 bEA6uIBbYOl31wHJee39LM+eQ2MZmoBQGfzNnp0y2v1zbEpq7EeCH741TikN9Vqri/rXy
	 kMCHvLaa7BzGLNrWcSuLctkc/2KlmDDSOZPuQcmAUEuep6NTH9qNbw9EiDHWm5SydvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fmiQnesV;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B53606A327
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57B53606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fmiQnesV
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2efddf749e5so985055ad.1
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 12:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796847412; x=1797452212; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i9nhvaLoCHlCTOlMzemv0u9BHztHblZnwWmHlsR6Hmc=;
        b=fmiQnesV5uHkklJf5DALC+MfCjDsrCq0kyJoXe2EVdhezBQxzwFRmbo6Mk7MR8e1aY
         FC9vzNgIGAW5OnN/4+qorJ0PPh+xbqWZwzZdTeSy7S1xE7fLUHNUhgSb2BSfhuCDcR+w
         pg4zOJEsk8QSPB3ol8mFGOI/t64IhwY0Z79YBFJLdQvV2zXEzdjV/5XMJuoaDNHYuBhw
         UiCMoQRpeJcgp0SraIaEEVHUaeUPRF1iS3tLRcerusp86UA8YNwmE6Z/V7mhk9fss44/
         kYf3lHMn5x+Tw0GvbQULOa5uXUwxOI0yoZG9SWajHa3Kp4xrM2SucaReZyQC/DAKBc9u
         UFLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847412; x=1797452212;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i9nhvaLoCHlCTOlMzemv0u9BHztHblZnwWmHlsR6Hmc=;
        b=XhhGbNb8tDhtIs2rXUetyWIHiCQQI8YEpYDSpSeuXCHWoziX2Hp4c0MGUpzL7+pC+g
         S9pom85YNh6HF138aKcSwVrvqdl15WfROShhpQ0SeGLzwZqu94W/jnteCutpzFnSvXKO
         F/UZgQ8a0r5zAglWLfn2FkJUfaZCow8gYdUD4u8d/s31tE8kWBapsgTzCMaRbizBvjGK
         mcUe5FwuVAjKQnHWtL9olmM75d2+iEbVWpQDV66L/k91K+kAdPkEdIvt6mKZZkXRxNpD
         vNwXk//RyT7pTytQxKQNXJ4pbU6Oj9x6CyVW3Vss7ZL8qNwAKEzlFfTx6G2ZH8oZfLtb
         8u+A==
X-Forwarded-Encrypted: i=1; AL+hErHCwXzBZlQ8sF0inPUMXAh4KbWASmFVDHyc6MXWt8w2nlOJ8o+9KgSZr7wW7qWs8ly+EyA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHN0xwD7iSCNPbnjDq2TSkFPuBsNIHI3Ev3fGTXekP/2WzYkxK0
	tSrM93AMSjYoWAwx8oES8CZAbw4WB0hhBo8uTI7JVeIXn1YnQSoj2+1yX5munFOa2D8=
X-Gm-Gg: AZFdTZeMiFWXwaQGUpSBBd1BLTc6lAQGXU6F8SR7Ey1tLcFz0fPzAUeaLrWVZoJE7VC
	In7Sh3G8ylTBaX2Q7cylL4EHehbiNz0EnSbQDRfMU4Y6d3Mc2chIzE2hYyuN9FMrX3d71bydR+p
	SfCsfgibp3pM36YvuiRJ7H+JpRboVa5YsovnfAXziTETF+CVRgmVMxpvT4dkGxunZpB9BehGkMt
	F6szZVbl+aysdj2QTyy0gwNTtC7SxPgYkDe21ATrV0UJaXeeZkPSFz+piZ8Rp27WauTrjBNMGs+
	wQ4h/nBcWEwZvs9fByK6lave0mKIW8gifqXxf2EmhSOhKzgTDopWKucB2Mbcx7UF5yoVoclUJit
	6OL7InoIxENjSxtCCJCoWnO9Suy1/YHQLFtO3JQCuQfj5qiKHay7IjSiqpzORKITKqTWJZzCPwr
	XD3u9ooLSo0Krv7Pc2zvPVNRitJYg6KOSCwrrf8zvPGGYoSag+3CXtCBHOGrqEVaVir6qUuUSDd
	ziGuVtyyJ1S4CWfNg/M5ALve5s/mwM2+w4pVhGHHVeuRO3+r0o+pOkt1SU+fGUYe1V1I7tVCnCG
	oHPL4m6OTDBNdpSRJrOyUAocr42gsBG+p+wB7JHStuXRlZ5GMOHpS8w=
X-Received: by 2002:a17:903:3905:b0:2f0:446a:dd3 with SMTP id d9443c01a7336-2f4573795c0mr3765795ad.37.1796847411591;
        Wed, 09 Dec 2026 12:16:51 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:16:51 -0800 (PST)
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
Subject: [PATCH v7 15/24] hw/arm/virt: Set proper conduit method for Realms
Date: Wed,  9 Dec 2026 14:16:18 -0600
Message-ID: <20261209201627.358877-16-mathieu.poirier@linaro.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

The HVC conduit for PSCI is not supported for Realms, so default
to SMC.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 hw/arm/virt.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 0b11f7e328cd..0ed6df4b9b9e 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -273,6 +273,11 @@ static const int a15irqmap[] = {
     [VIRT_PLATFORM_BUS] = 112, /* ...to 112 + PLATFORM_BUS_NUM_IRQS -1 */
 };
 
+static bool virt_machine_is_confidential(VirtMachineState *vms)
+{
+    return MACHINE(vms)->cgs;
+}
+
 static void create_randomness(MachineState *ms, const char *node)
 {
     struct {
@@ -2963,10 +2968,11 @@ static void machvirt_init(MachineState *machine)
      * if the guest has EL2 then we will use SMC as the conduit,
      * and otherwise we will use HVC (for backwards compatibility and
      * because if we're using KVM then we must use HVC).
+     * Realm guests must also use SMC.
      */
     if (vms->secure && firmware_loaded) {
         vms->psci_conduit = QEMU_PSCI_CONDUIT_DISABLED;
-    } else if (vms->virt) {
+    } else if (vms->virt || virt_machine_is_confidential(vms)) {
         vms->psci_conduit = QEMU_PSCI_CONDUIT_SMC;
     } else {
         vms->psci_conduit = QEMU_PSCI_CONDUIT_HVC;
-- 
2.53.0

