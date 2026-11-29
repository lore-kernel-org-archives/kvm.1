Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795929521;
	b=v8nMAuplXKyJDIjDos4lC9czkhLF+zK0tD17LDXf+AJNlLlOnL48i8TJ9ioMkHApBeya
	 N7rTFQ/4h35ofAcIDDk1QE0H/2ISr6xkUOtmr1XfgGkNZXMTltWBd9lyVlWPcvhP45Mie
	 EVqxP1CNc2BwdIPCGVX96pjydtV2TqAipWfOxnqibqzrEuaXQw0yrJN9VSPo+xIVvHK3U
	 X82ZX5SWkxJVqi33lNyJP8dOu7kesO37VuHOss4MEdNFhlo28yCfUHE5p5BVG1XHPWQX9
	 e1vqkuev47WtOfw2L0iwR5KxdGssN4pqwFZH++1vSwvZLpxlhFhe34qPI+vStVt48DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KN2MjU1LMg74XyaU1M5w7o/8xkfxlZSxU+iWydJWEEU=;
	b=UndCdzt2Q0xr5UH0i/cTygsQFJVzXj/KwsgtHC9Bb+gpzTjqU5NuFL6R/OPVRrJUwsvI
	 jxBkmNkOAoTMJTKcEs8JaCHPdDEzNfiRYW0/cSbWrqgYmu0nMnzdqgT2lMnS7eH/l4pOA
	 vL58fFnPYQSj2g5BwixEsCeGVdJeQtppfB8u6gvqkC60kJ7qVhNxlz6Ayg3opj+B2xm4F
	 bm25uD5nvbH6L1+GfHi52YK/ZSdZzd1PM3fABf/sIMTO1nVJ0de0Vl9EL6UJEmKCRiaLd
	 L5OsFLQy8kY4tNqgBHMwHWE1STenupqTRe74LWR6oiBouJJBEZPgfbIgogyd+guV4Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFh3Jind;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C13606A323
	for <kvm@vger.kernel.org>; Sun, 29 Nov 2026 05:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93C13606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFh3Jind
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-716b58a4365so5245907eaf.3
        for <kvm@vger.kernel.org>; Sat, 28 Nov 2026 21:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795929518; x=1796534318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KN2MjU1LMg74XyaU1M5w7o/8xkfxlZSxU+iWydJWEEU=;
        b=aFh3JindhFg4o5oQWsAxOulZgDZCVTkKFO6LITQDs7J+C+ynT28hO4OhcqgjYziOx+
         tfOjI6xnODbtY01tZ4JYdH/lC7unf8nLP7Lb0lXbuoH815u+YM+mba8D8JHjgea0vRx6
         p0an4fmb9S9V3UiP0LlVNZ/BQGB9ozD3cX4UMXbDx7YAnl1UWc1Rsw0DAWud1H162bNB
         f2eEDmAm2FGCc1C4paQ6ciPHCKy1jivQ5YT9xnAZjwyxhWGmSVk74WNCFQzSSA4eC8AX
         1d69dZziOH5AIEEsyqV6Wylmi0vqBMiskv4aiERuvx3Y8whKSNYJP9mfdwYUiK0QyNaJ
         FGAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929518; x=1796534318;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KN2MjU1LMg74XyaU1M5w7o/8xkfxlZSxU+iWydJWEEU=;
        b=IzX7yc9IIokMOmi3fNberEkE/dBl6MWd/sVRbZNmF+t7oudmCcLpGVFLBphKNR2WQG
         NaeM+1N8rw+MPObHksEKXU99STW8ryBKfY03EeBmDEAszRzywgJHXZMIdWsP/ZI0hNNP
         5+lZNiNbfr6o4IW50HFEebFegI8cb3lXGz80gs/4khu4MvzVRzJaOFpJbaA29+SsreH/
         V35+xwwYiNtv/050WtPEVSEb5/9lsFEQeFvIYTd3QgSgW73lwfSjD9LoEjWkhYdWHOPS
         INeQZGWutVRDzzt29tgcE/GL+lYgmdfzDLEGwtSbrUoUx8RLlKLtXF1k01ggTDuBDgpz
         nUrA==
X-Forwarded-Encrypted: i=1; AL+hErGkQBUgtmxGK4YNTd+/RQjTXwPT0lsqQh5AKSsWhhDzONyOFGTIV4Zyl+0k08FBOe3Ue40=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NCkY+Za0Sukypaf5nvqYU4Dp4ZYW1A/g4VZdVuom25OtIDmNu
	g/1ZvgxVWqZxamehJZSHzS9iZbrq5N8trQ0BeJR4q8kvHGKNMdIYsFZV
X-Gm-Gg: AZFdTZdvu1ykMcz9dfUuqAsqEtAGDoaYz+LObFR0gRaVfkApZWKz262vaKiXPpb06Ll
	ZRZypXPBROjPDELNQaoqazZMDJ55NrZqJmbqROXegOBeKhTqSE3AAM3e1B6sh4aFjVzk5RB+u6G
	GFm8bjEB0JfOsdtpOptQSfjKvdJff4+b7t2Ux5QswX/5IvBTvzkVmX8cMVU4ZLH3IVMBD/PpDgz
	elv3wVDtxS80UMjm268JsdfZMzP4YxHY4s+XD0CJM+4MKb7qKADawQrJeM5gsqlj6U3HnhI8WpX
	JOgr7d24yBerAtBAklo56uoVj9DcOfq2H46dqHYBc8RybNQTd5RWcGYMz0ShfyFhWFiOamFZWc4
	w3gpxR13Fv498MJXnCeXC14IQ7SrleQ1w692BYVy3yKaGUD9xItoXP5bk50GLjhTRcNH+ys8fEe
	nYWTB+UxqfUM7P73Cp3/8GU3jNYeM3IanFSKupifYCIoJ7w37+5dkOg5v1+HZCVb7sqnuD7Fouo
	rKtWoy0xGJBLPpDj4JwaUsQ4o3USRkd/lVYqyjPJoO4nXKjJ6EzsW59evKCIY5ux+t9Dijp3/4n
	EzIEZbYg/VfG+TJOO7bRHDV54+Q=
X-Received: by 2002:a05:6820:808:b0:71b:1653:93cf with SMTP id 006d021491bc7-71b394d5f46mr26504875eaf.51.1795929518508;
        Sat, 28 Nov 2026 21:18:38 -0800 (PST)
Received: from localhost.localdomain ([107.192.152.67])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b380e5472sm21007101eaf.14.2026.11.28.21.18.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:18:37 -0800 (PST)
From: John Ho <jckmail23@gmail.com>
To: seanjc@google.com,
	pbonzini@redhat.com,
	kvm@vger.kernel.org
Cc: tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	linux-kernel@vger.kernel.org,
	kernel-janitors@vger.kernel.org,
	John Ho <jckmail23@gmail.com>
Subject: [PATCH] KVM: SVM: Replace stale references to svm_ir_list_add in comments
Date: Sun, 29 Nov 2026 05:13:39 +0000
Message-ID: <20261129051339.93508-1-jckmail23@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Replace stale references to svm_ir_list_add() with avic_pi_update_irte().

Commit c3d591c91f9c99a35f8cf80d28ea689214a1acf3 ("KVM: SVM: Take and
hold ir_list_lock across IRTE updates in IOMMU") removed and folded
svm_ir_list_add() into avic_pi_update_irte(). As such,
svm_ir_list_add(), referenced by the changed comments, no longer exists
as a function. Its functionality, including usage of ir_list_lock to
ensure up-to-date entry information, is mirrored in avic_pi_update_irte().

Based on kvm-x86/next branch.

Signed-off-by: John Ho <jckmail23@gmail.com>
---
 arch/x86/kvm/svm/avic.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kvm/svm/avic.c b/arch/x86/kvm/svm/avic.c
index 1a184d167fb5..acce9ba11d6e 100644
--- a/arch/x86/kvm/svm/avic.c
+++ b/arch/x86/kvm/svm/avic.c
@@ -1063,9 +1063,9 @@ static void __avic_vcpu_load(struct kvm_vcpu *vcpu, int cpu,
 	/*
 	 * Grab the per-vCPU interrupt remapping lock even if the VM doesn't
 	 * _currently_ have assigned devices, as that can change.  Holding
-	 * ir_list_lock ensures that either svm_ir_list_add() will consume
+	 * ir_list_lock ensures that either avic_pi_update_irte() will consume
 	 * up-to-date entry information, or that this task will wait until
-	 * svm_ir_list_add() completes to set the new target pCPU.
+	 * avic_pi_update_irte() completes to set the new target pCPU.
 	 */
 	raw_spin_lock_irqsave(&svm->ir_list_lock, flags);
 
@@ -1126,8 +1126,8 @@ static void __avic_vcpu_put(struct kvm_vcpu *vcpu, enum avic_vcpu_action action)
 	 * Take and hold the per-vCPU interrupt remapping lock while updating
 	 * the Physical ID entry even though the lock doesn't protect against
 	 * multiple writers (see above).  Holding ir_list_lock ensures that
-	 * either svm_ir_list_add() will consume up-to-date entry information,
-	 * or that this task will wait until svm_ir_list_add() completes to
+	 * either avic_pi_update_irte() will consume up-to-date entry information,
+	 * or that this task will wait until avic_pi_update_irte() completes to
 	 * mark the vCPU as not running.
 	 */
 	raw_spin_lock_irqsave(&svm->ir_list_lock, flags);
-- 
2.56.1

