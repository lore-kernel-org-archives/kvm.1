Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796276102;
	b=h42Ng2YpnKf1orH2H4gHG/rTWg0ETcOceMY5zA8emS9seMy3J2BmPCJ/MXIRdAhEhPX0
	 2oXbFLCZup9auv0GSq4H2L8VQCRFvC4EnahG17GnTk35wzfOox7hlIh1l5XAqnETIsLUm
	 gsVmeDHZErMBafutXyAF23ELpxLp7mjAGVyziOykmLG9SMi6nh80+5cpapk/F9IsenP3x
	 9o+GMmNCpB/z5tuoXWJrQ98jWyGdLIUIWBO5Z672LrNj+hV1fsjpY1kfP3ROGwWvF/rmy
	 c+qiHZXW0HglZnf/l3IBXHvjvb3YtnZu/Op3vI57I0//1dEaKtKAoksokJA3iLRfVtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=442M2KN0ggukULeQ1HQAdOL9UwE02NyL9RpvHYqxt24=;
	b=hezYKWS1tGVi8Og6F62WfFkfk6fe8ugN3m70CdGXJpheluvPy8iTPg/hmWJp0umITihB
	 1BI3UEvNEXWF9BxMCSGJCfwJ42igmC85vpKChSQepH4AAvaQtrG5eCXezMk6/vyZqmQJZ
	 PxBffvoRGHn6RGB+KCtAGbWY66E7vb0qeg8fxo4rJRqxaFJZ4QHBCATKBVEolLxS23KT2
	 R0n7KONeVL5Mg2Cr13GcWABLR/FgGWyMCAU+vkknQtXGqGMvvjA25mCuLt/7zWJs7T/ur
	 5nljDMnxyLYnYrMpleRdGfmFHgZVs88Nmau6eL1pTeWrPc3Qv4B780/DrZ3xqlVu9eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zh49qM+3;
	arc=none smtp.remote-ip=74.125.229.131
Received: from mail-dl2-f3.google.com (mail-dl2-f3.google.com [74.125.229.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D4A606A334
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 05:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10D4A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zh49qM+3
Received: by mail-dl2-f3.google.com with SMTP id a92af1059eb24-1521c45a248so10575120c88.0
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 21:35:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796276100; x=1796880900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=442M2KN0ggukULeQ1HQAdOL9UwE02NyL9RpvHYqxt24=;
        b=Zh49qM+3QX0uRR+eRVot5SikeWmH8NgExKPbQTOO0noA5QnW68COCQR1QLStZBP9QP
         0TJiUnbbXWxFG4/nNLJuw85xvEXeWT4i6oY1qs92pHNGlueO7tG4oyJMNwicShj7MvIN
         ZraUEg3r9yLmGp29rv5FACO4ox0IJSxe84ITJfvgw5cdAFT4X1eNWkfZNIkZ1KRiqY2m
         /+YDSHUkXk2bbLCYxjcGumEbqGPWHKwd8QIx+4NumOoL/DEKNjq5+RNz3Pl04VOHiq0t
         bxSqDz+qPmdZE9Lks/a3OTi2NASC9LvMVox/x2ktTOgOO9+VSGqceCr84xYle81pw4/y
         bI6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796276100; x=1796880900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=442M2KN0ggukULeQ1HQAdOL9UwE02NyL9RpvHYqxt24=;
        b=16BU63TOBctE/7OKoxxXN6ikZDY97iJa/GC0IvyE2LvYPro+gpIvHielfc7t8ikQBq
         kygnUPcQzSx2Xg2a2EYS/UcXxe0tf0zudMytAU20Lf5mECVYZ0mzq4/R0pV/xWKypo1Z
         ja54G7Z26jlU2TFcFlvMICShDaGmQf4XXqBku9K+M0BZTn2Jk2tpZIp1ZrIPGSA/6i5o
         AOG1eHKnN3elpzgTB+7X+KMJ/0fnY4GKfKF0N+JclL2ISmAUeAr0S64YNlrHLuLbMcqT
         DEbTb/RpOpmORKEoCuMyDwwUdfYOunUWHvNCFQVkqutggfr6U8N4psxcc7opJ7JvvJJo
         8gSw==
X-Forwarded-Encrypted: i=1; AL+hErFMZTNWP9pB8CimzkzpxA4i3JmwMBU4Jb7LvMen9nWB/Ff7rXa/fJRVqgz1FHcots0fc3Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/A1bfVCw7shDVqGd0sYNI7hF71Rdk8J8UIPvuPvYkWxwr9+SWV
	1G1Kv0vvNYgJvZku+oGGtxAi0aiV2qIzqvnbVnmiclIKp7HPFGYgb59T
X-Gm-Gg: AZFdTZcJTYOr97sbGYWuc8Tf/VUUwY6flmWkUapLIbaGMwWSwHR3+w5/u4ZluXswtGH
	pfD/2lnJ76N/sXzy2uiBFh2gMasJ2KZtGbNviVP6CDvFqYtpZ2stYk1vCZpeb70zxCf2k6Pslgx
	zmEmGWnbgdQnMT8gHnmUta2J4LSHxinuhl5YtAPcJ584Tua6BBT2lbfB6DZS3Zx5cw9IzomaXln
	V7QVS2OaUEIZX2dqT2/pt34v0I7H1Nt6AIQR21NRjHpf/fF0Z9ZOkCV8FxCgWzCTFvHRH2XJIit
	2le91UTsCLmH8RKhvXJAT2Cv8VlqOolbh9gTouZm4wWHY5WfUMtTs33sJa6MUDj4YgD5GsHALJo
	JtgzSJuGQizM3+elIL95T3UZcPkatnIa8Uik79ONSA0tg4aMCsqIUWf11mZqhqCgIKUJ/FulXMF
	B7ROPcXP/tQXAWjUMO8eGWi5MyvevwxSMxH+8dg6d8L4wYVF3IBmRyH+kfkOS5zUrujf7gxai1l
	R/k9SsdX7BD30+/7Z8xnGHOC3/jHK5mDVcak2HXJ8w6LEYAsKge9sFrCzCtWkDzzQtjug0pl/u5
	RLdjFrpjc7nXbzNWB/MbJX8xmDCxeJfDQZqi//2ZcPhCcAYybrmtCuRa5HcdAFxO5m577Nn9tUv
	w7uvAvKc=
X-Received: by 2002:a05:7023:e5c:10b0:1b5:d170:5d37 with SMTP id a92af1059eb24-1b5d170c02amr73546c88.14.1796276100011;
        Wed, 02 Dec 2026 21:35:00 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm122877169c88.5.2026.12.02.21.34.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:34:59 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] KVM: nVMX: Check the event injected into the HLT state on nested VM-Enter
Date: Thu,  3 Dec 2026 05:34:48 +0000
Message-ID: <20261203053449.25917-4-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203053449.25917-1-youzih27@gmail.com>
References: <20261203053449.25917-1-youzih27@gmail.com>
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

SDM Vol. 3C 29.3.1.5 allows only these injected events when the
activity state is HLT: an external interrupt, an NMI, a #DB or #MC
hardware exception, and the pending MTF VM exit (other event, vector
0). KVM does not check this, and as with the SS.DPL check the hardware
never sees vmcs12's activity state, so L1 can inject, for example, a #GP
into an L2 that is in the HLT state and get a successful VM-Enter.

Add the check.

Fixes: 6dfacadd5858 ("KVM: nVMX: Add support for activity state HLT")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 arch/x86/kvm/vmx/nested.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index 82618f74d4ad..2712648915a9 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3281,6 +3281,24 @@ static int nested_vmx_check_vmcs_link_ptr(struct kvm_vcpu *vcpu,
 /*
  * Checks related to Guest Non-register State
  */
+/* Events that may be injected in the HLT state (SDM 29.3.1.5). */
+static bool nested_hlt_event_allowed(u32 intr_info)
+{
+	u8 vector = intr_info & INTR_INFO_VECTOR_MASK;
+
+	switch (intr_info & INTR_INFO_INTR_TYPE_MASK) {
+	case INTR_TYPE_EXT_INTR:
+	case INTR_TYPE_NMI_INTR:
+		return true;
+	case INTR_TYPE_HARD_EXCEPTION:
+		return vector == DB_VECTOR || vector == MC_VECTOR;
+	case INTR_TYPE_OTHER_EVENT:
+		return vector == 0;
+	default:
+		return false;
+	}
+}
+
 static int nested_check_guest_non_reg_state(struct vmcs12 *vmcs12)
 {
 	if (CC(vmcs12->guest_activity_state != GUEST_ACTIVITY_ACTIVE &&
@@ -3292,6 +3310,11 @@ static int nested_check_guest_non_reg_state(struct vmcs12 *vmcs12)
 	       VMX_AR_DPL(vmcs12->guest_ss_ar_bytes) != 0))
 		return -EINVAL;
 
+	if (CC(vmcs12->guest_activity_state == GUEST_ACTIVITY_HLT &&
+	       (vmcs12->vm_entry_intr_info_field & INTR_INFO_VALID_MASK) &&
+	       !nested_hlt_event_allowed(vmcs12->vm_entry_intr_info_field)))
+		return -EINVAL;
+
 	return 0;
 }
 
-- 
2.43.0

