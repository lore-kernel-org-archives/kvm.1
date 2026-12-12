Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055997;
	b=0TJODWQgDscJ2Be+CucWn6LSNsofA9x/dLktd6PFdq9cWdwCc2UgJXMsWF2OquRCZ2V4
	 sx0JkEZQh833nbi/2cuq1iBL0EgOODie0fGsRVqIFT9UaiJt6U+DHBnHrzhOG39lY+eEh
	 zvLqsbSETMwLyT0bb0OMpk1p+ihKJNx2Fc3Q4ySWAGRvT2UaPax5volMdHiH4NSVA4XyD
	 a+c5Y+wNXMukcaSeP38clKPer8mvwyqzgAj+azuljkQBLuBF8DCkn9rYdd8HcyVds0xm5
	 Qwst/CgH05thN8Y2o6POSC+oNpCvfWM6mOz5Q6pPeJoMp3X2NfdukEc727WGJh9SC4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DGlTCylGg2ZF5zJzMRVDyqzOg8K1h0fh6KPj9rCMCW8=;
	b=EwTUusuGH0mGoEQ++WRxpynpmJWgWGpG/SelViwNCjRkprewtOyVzeRWpkhtynefQepA
	 qyTa1tPMwrO1BEmvdbn7t6hD1XGZFNC4RmvDpsv3zhLSb8nxHUOPxmeIfF3/IjqIdAhhQ
	 Gi4wEGZbWckQ88DLHKXfJejoPm/znWR55Wgrqx3RvQ6AM1IQ6s5MoPzYbUZD6XFYZwQUs
	 Im35GTkVGq1gbTrDQF2nOucGDDlfQrW04D+alm4C/7XTqZxWhbobJJ3QYJVP09RrMhgvp
	 ll9NJoJEd1EYxhyE7A0WgIUojhigt01crCRNVadddZLM8fTnIjdKAVkDMSK6WKmfATw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BEw+ETt0;
	arc=none smtp.remote-ip=74.125.229.138
Received: from mail-dl2-f10.google.com (mail-dl2-f10.google.com [74.125.229.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB75606A6A9
	for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 06:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAB75606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BEw+ETt0
Received: by mail-dl2-f10.google.com with SMTP id a92af1059eb24-1b5d6025790so628387c88.1
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 22:13:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797055996; x=1797660796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DGlTCylGg2ZF5zJzMRVDyqzOg8K1h0fh6KPj9rCMCW8=;
        b=BEw+ETt0cxQCMy8mUZziCO+mPwcvmos7nvRx4ruy5aYqBaaBME4Mk07QfuMkJMFnRx
         Alj5C2lQGdCuYrDq6D0d6twevuWRHKaq6+2Oyl37Tlnu9YjapFmCeaPAB45xDk2G5u1w
         nQG2RN+AObgrzOL7M1HjeLprd+5mF07tgDc2FoTCTdJ+HL+32ibxjfkyYpc8+UVHMaBx
         QYJne3/nyQPC/htM5poHYE0mf9VpL8SgPBil50VleuWvzsgHwO3PBw408H511ecDZELl
         2KZ8HiSPDg5ibmtJWWxwqKIdKqfeCo7SmtEWzNtfpNvNI6gj9bpRBq9Lt9L/Ua6lmdRM
         RczA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797055996; x=1797660796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DGlTCylGg2ZF5zJzMRVDyqzOg8K1h0fh6KPj9rCMCW8=;
        b=o7vadkK3kngiZu0Gp8XoTFNwGnIsgr/x/QatBH/Me6twdZOVYHV9ZjCtVBqIfrqUO7
         Y1PfRcG0UlfF59h1HwBSdYtyAXzn0NfKg9oBDLf61hbj24oLtUZunDjE8o98q0dJD4Qy
         yFwnsWHkIf006Cw/i9JUFHZSWZtV2+24eTzKqcFVz32/aKMMkAZeZ2i3Y74kg7UKtC/a
         g4wMppl2OekmdFFnk2KZWfPj7aM0V0fFLVtKkTb5N1C27qbTjfi1smhEEnqip5s+tjuX
         +Ahpum+/fQlwkzlOl8r7EgR/moyJ+VTQaA2+tDlJFvuEgm6MvcJ21nJe7rBXcjOTjWlU
         NX7Q==
X-Forwarded-Encrypted: i=1; AL+hErE42rOzlPenhU6rKYjLPa0w9YYJg0yMzGQnwHdsOy/0Su/6e3qjq7QQwCU1w8DfAE/noFk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/r/zXgV26b35YmjoSzOlirmcHgeyuuIqdQ97dbxLYggrQYT6k8
	kLD/p+PhTiCwlUNJWBx6LsZ5PzdrEeLsi+U/lW6VSuzSzDnlFOreUAMP
X-Gm-Gg: AZFdTZc3ho+LyBpZx5nUrXwjMKg1vcc2BQ0M5eg9tMw3n4UHHpcqt820PFrmdXYMJxD
	UHmi+K6R/L6y43p5z5aGDqaXKbFoCRm6pfpRDhjvLqygkM/QBOmfoUMrDk8XhIAQj2HgQqbApDq
	llblWa9fl8CwlT/FP9budQku+hcq0wSPlygqDoMIO/mAZKNf1813dHQUixe6h9GRsexMfT+zZi+
	Cy9WaFMXGIzFjYQiLIzETSfv4wRgIfnffrkW4cV1BkolXPKsBg7W1h3ThIxIVZLjaFgZqVY2IH5
	k8IFB5I9ctmxH5ktUy70WG1IY88qKYlFms595c+gkX84hkmTZPPM4ZAIydU/MeW0T7Xgvxk2xer
	oXFQ2zDchDL0CmOdfL10ATFCIFFT7yypIC0kLCG/AhlIw+etHngiAL1gSgm50j5Amnh/svcpOry
	8mfiwQa9KTqloLDns0uNUZFAR4poufU6aHiW7skbGuMMkPBU2HDv3bbnqE4KkER4y3vLcp4WL/E
	Noc1suvz6SDNPaJGYw6kwGq6k2/Cebs7xUtckmTTnn7mOITxy/FbDxcsn2Oo7q5IJDI82rM18mS
	8R7gMJcXxJSV630kYc0ojpV8BAba4pPQOCpJdS8Ie2ynyRrnMAsPd5GlANX85RXCG0cSKtZFoBQ
	QNtJUii1F
X-Received: by 2002:a05:7022:b047:10b0:1b5:c1c7:6a41 with SMTP id a92af1059eb24-1b6252bbb7dmr39072c88.23.1797055995835;
        Fri, 11 Dec 2026 22:13:15 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm2853207c88.15.2026.12.11.22.13.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:13:15 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 3/4] KVM: nVMX: Reject nested VM-Enter to HLT with a non-zero SS.DPL
Date: Sat, 12 Dec 2026 06:13:02 +0000
Message-ID: <20261212061303.3478504-4-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212061303.3478504-1-youzih27@gmail.com>
References: <20261212061303.3478504-1-youzih27@gmail.com>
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

SDM Vol. 3C 29.3.1.5: "The activity-state field must not indicate the
HLT state if the DPL (bits 6:5) in the access-rights field for SS is not
0."

nested_check_guest_non_reg_state() only checks the range of the
activity state. The hardware cannot catch this either, because KVM
emulates the HLT state of L2 and never loads vmcs12's activity state
into vmcs02, so L1 gets a successful VM-Enter where the architecture
requires a VM-Entry failure due to invalid guest state.

Fixes: 6dfacadd5858 ("KVM: nVMX: Add support for activity state HLT")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 arch/x86/kvm/vmx/nested.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index b74a8d7e2d2f..be2fe8fd89df 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3259,6 +3259,10 @@ static int nested_check_guest_non_reg_state(struct vmcs12 *vmcs12)
 	       vmcs12->guest_activity_state != GUEST_ACTIVITY_WAIT_SIPI))
 		return -EINVAL;
 
+	if (CC(vmcs12->guest_activity_state == GUEST_ACTIVITY_HLT &&
+	       VMX_AR_DPL(vmcs12->guest_ss_ar_bytes) != 0))
+		return -EINVAL;
+
 	return 0;
 }
 
-- 
2.43.0

