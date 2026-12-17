Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543508;
	b=Su2sVwkhMQED4vWPX+/nXXC6ghBcQUkoRJKb1lOJIMd994L3Onhl52Fc7YwBfA2dmwsG
	 04BaLc2Sa5Eve1ABnwxizuHDgAxYTk1wbqnO4O8LgRN6QzxTHGqNFtEKoMU8Ki7C9v0yr
	 UzchBC5oQ0yvgIq9RzOQ1yX8W4Np5cxShj0TJJz0otzc2WyLVX8Hu2W/oesNqUX/A/6mp
	 xC3L6wOieSOf8REZzTxSCmhhc2J3hRPbIH7/kGP1nTp5jeHw34mxgxwqTmdblco0NgI2W
	 ZOBuRpulK3KK5A2chBEhRpHBIltiLsGxXBcIK7tspAy0KHoetVRBWlgz+HIcOK0lLYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=i9nhvaLoCHlCTOlMzemv0u9BHztHblZnwWmHlsR6Hmc=;
	b=Veaq7g7rLI5BJK+xIGjzAVRfO9KO+aekl0Hx6nTDemRf/+vyLMIVGZb5cRNmHpRBLNpH
	 eXBJU+6YFeEpPLu0VGNSMm6LrzQF1CeTlw064hyuriNBaAX58eO5xxjaPzmY38vB3T4kI
	 DqatO6noMq/RnjS3upW1UOXOUVY0UBQUFhBPhaS+TBNeeIH4KFcyAlpd9wcYedVZGkt33
	 XgvuWOGUK4LutfB0esdCF8PfQoSuG4FATKNLcq7gZlz61GTA1gHyUShHyZyxN15BNPIgZ
	 ZRqNp4EGQztZtRsuKWz0VIRX+wv5DcvXX2TzNH75RVAfnX9ec8sproKyhPA0RlayqhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SuoqyWcX;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53EC606A329
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A53EC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SuoqyWcX
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f22638ba4dso268213b3a.2
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797543507; x=1798148307; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i9nhvaLoCHlCTOlMzemv0u9BHztHblZnwWmHlsR6Hmc=;
        b=SuoqyWcX0szaosWITX12rlNX/Lo6CBVCHbSSqYcjBsOiQUvfh6BnvdlOaex6fW6vBO
         D3TkMgx0sg7iCpjJw3SxOckxpC66dAlTIlJWMwo/XhPrEzQuL+KvjfYa5eo53y+Gzt4k
         sMQK7ml2Q7y2Sqe1Hw1ywXmuQECp/HKqHKh9xHl9riTOPn3Lg4HxV/IkTnLEsG4Rfw1/
         xb0Y+vgfwuKHFqn2Sa/AEo9uOn+u0yajmyPus8fGPMjLn9t+W/KRUmZqjhayhJhVUtN2
         PE0Pkb9Nt2tyfNI8dqaadJKX1sW3PojBaiYv21j8a6Wkcq+hdFlRuTcbm2u7YqrPRH9G
         jsHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543507; x=1798148307;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i9nhvaLoCHlCTOlMzemv0u9BHztHblZnwWmHlsR6Hmc=;
        b=LpG4kk306BWQDWzY35YaqmGANj7BllWTX8Me2l6ROH4lMfgBeta36HpE+CRQHmVFwT
         uXavgX2UyM1+k0LQ04kBNkKJhWldd/YhneCw/xIQBrP+WPv0wry74cDPYqmpTKkR7/c4
         bETJ8o/Gvv9/Tdr/o9HTU2aROiDlqgBx3uMAOeK/wfzGnLi+dVdNAwm3VSZlAF884+a/
         IHzaGFNhz0CNgiskuX4LINU7BiivR80ilhgWIZT0SygM6QnJ5G8pR0/79pOmtKFd7OV0
         iMO9XFSy0Zw8OqJ0AVNpO6yWXhiRHjljZ816JKAxFeNh2a33hAYPdo9IBwYr6kpl3FRr
         qz6w==
X-Forwarded-Encrypted: i=1; AL+hErFANGOs53afhDx7vgEyI+9WMI1mgRO7FKx2Nx/yt6LVr7Bv+5wtyWhcWFvf00Gb2dIFacE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdRc/fJCEZUncq6j2m9rLwTP6yXZOwI1SRXXd4UoCVhqNzaevS
	8tgqk64WFDjM60/jyBVX5/AIKljKEsifVvO4NX8CcwYAO2jz8IQiKQm0LciL933E/l4=
X-Gm-Gg: AZFdTZfO4ywNi7cIn0/cxpou0ppQln5EVRlN3wFdPkbkH3Uk+8smeWIDEKqSRXTfOTz
	7bpDLOUVYQrqPOWTjNn+ud2zr3hxcjB779TemsJ+0Ku113BlN2EN+GGdjbXXhT2edzm27U6Y+4E
	pTO02Voo/2Fs/WkPCwASmsZQY+Ea9x3c7V+PCPZxKvR/EjxGxigyzeKbL4QSRyc7uwVHUQY7TWj
	4pf7gtp1S9YPnvsD22f135FSaE1BGa0zj2zaRezfv6UKOmoA/C8G7V8jWoFH81PNWiKa/n/GGcY
	P45m4UwDO2iaafYLOSPeh0YLRix+V25QhlF8dulDA5dEvjSRvkY3Dy3fLdErDElrZ7GXpRj9i1D
	fDU4l8jOzz+8Lms2KHxzt0jZuUtPeMDD1dDpfDIrDG3kDsKbdgGgSIvvMQfh8Q5dK+VufWFcy8u
	f0qnlvVHquYgAheSGin02dnjPNbEku2pMYWmHhbnwA44iIycOq9RQsgfsNfFlCrBgY3a1iJfCPf
	H3187CknLkcliKMzJPgSodLAhq9jN7SSJNRSzstrooJID7/X8+QXW8sJTyWd/jzCxOBKo2sipPW
	/Yxt6xFwvZECujAHzY97osVRTcyxXifgzaZD3tDvpo49OfNIxheLiDwtPwrhoCVmiOBv3DcVIEb
	c
X-Received: by 2002:a17:90b:1f90:b0:3b8:b73b:7334 with SMTP id 98e67ed59e1d1-3b970029895mr2578271a91.62.1797543506894;
        Thu, 17 Dec 2026 13:38:26 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:38:26 -0800 (PST)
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
Subject: [PATCH v8 15/24] hw/arm/virt: Set proper conduit method for Realms
Date: Thu, 17 Dec 2026 15:37:48 -0600
Message-ID: <20261217213757.2945959-16-mathieu.poirier@linaro.org>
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

