Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622059;
	b=OYNQojQlpQfPFQ4CdSrlhkBbbGx1YhTlD73bUtV7sTH6t/NSGmmQXQZhCGjVG3NmEERD
	 p2NpxneniI1QsOd3z8n1pXrtQRCaH71e1vxGv1MT1C74c6zP3qYmIxAuVVVySIdW+6DVt
	 GyqWn0E+8NhgB+nsRyZeRjoAXnxs8gK+YTbitM9saqG9b8+bd+QUMKlpM54KyZHHJPrxM
	 /vIXZLrdRvgLL6EQTg9gIng7hfikcrzWRDAekyg1olROwU0HazSpzmVy+tuhFmgKwJ9gH
	 ugBu9SooXl2xGH7SqsiLUxPBt3NZ8/cGEpQ7/lHH/cV9BK79AoSuPIqntSVX5EoS6hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hfZknyn4UM65tZMo8xyDKWpP9juAxMjn8e1KW63NGpE=;
	b=h51viavAH4A7g4sHovm/xgEOocIDbfYS0L9JsY82UwneWiwR/UHMIfIhcQnurqs+h6LA
	 UkrOwhv6piLT/TToiEwSfqvbhqdED8oPQxqymwtpdbX6keq8ozAJmR4XInIlXz/A+UGcx
	 /2aJHLTGwA6bSv0Dy2Eh8D1+17ajuPxkLKfexEfyOLywZtn0F3mHxL6weX4XUDKkAyTHU
	 aicvwPum8cNqYEH/jcwP8Vgdsh1IAhlMA2dcPwqc6jlg21C8yxozPjAyl8CXvS65t5I0O
	 H5yNMs8QtU0K7GmuPudJtT27TRrtoh459dFHuriSbj4w1OLnmf/HQnWGwJZjrcgctAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li3fsr5p;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7475606A335
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 09:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7475606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li3fsr5p
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so45513905e9.1
        for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 01:14:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622057; x=1799226857; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hfZknyn4UM65tZMo8xyDKWpP9juAxMjn8e1KW63NGpE=;
        b=li3fsr5p9TJOizMgp2cF1KwVo7NLItBQ2qVYyUCA5Jl6VYMghQ/0syL6fCh4pAf+VF
         lZAGKYnWRHkGbggzHXW2X1IB8AGS1bQlcDefV8y2HkV5gLRcSocnYUM/PmPIRHiGy0yC
         jclziORcpbIifa91SZpPVaKGIUc47uRQtZrmmrwkNKXWPJdnWtoyXpgifUepwl02WXAs
         8Yf7unkn3Qusx3qvVGMlUqWWMchHxCqbG4klztXergL27VJcHxBRTumLwntu/UyukOLQ
         7E332/9lm7BYfzdlw5AeiziB8U+/s5W8w0/qdY0hYOFXvmPK7721QXUaj/ucUIUMevXL
         hy1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622057; x=1799226857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hfZknyn4UM65tZMo8xyDKWpP9juAxMjn8e1KW63NGpE=;
        b=oN1Mmg89ZBvOd6dQ/IGIBgFhPL/m4bb+UI0pgi/UYQgGfoU6rmGwPrkiW3yKmAbBqD
         xyyQQ79yCf7q8k4cB/HIM63gDLjbGu63dAUuzJhxbWlPULRUUGnjzSYdbVcILjzkGBdJ
         Slu9RW3K4kgmRM+N84bq00OkmZGozPlGFoenRAlN8FVaDRxCAAA+sgOfUCyxtQdPmFGH
         rJfOtitEtR3KWHOZJcCH6snEkvSibwQIam1sAnOUBtSCNa7kIfbTuuWFmvsMUXf/ugsH
         1ipfoskpH6XkcOobENWl+wUtPFXws2Lnbz+1Mg5cenE+NK4L5PdMEUrPrH7BslPPWQWr
         MndA==
X-Forwarded-Encrypted: i=1; AL+hErFBUutmF91+ApIKaE+kpWLh862Vpr1456d377hNwRhALjl3S3DA6leNaffi68bIFZqRt8I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyLvWae1xBxk/kZBld29hDN3RD2q1vfwoTG0ABPKVTpV+fgZh1
	39JD3bOTPt6yOtfdfpTDz0OYdQIGF5/fDkJB/DFslW//Uu1v0jaPmdFx
X-Gm-Gg: AZFdTZfGuL5ClHWndCSq9y/+iu1y8ei3QxsF/irLA5My/UqiTWwNWvWoMjU93ypc1pk
	E3NeTX6zFDIkOde4qt8mGSpD3kCXIhuV+B/xug1aS+eq82hK5hQohre1acbtGecAiDrGYbU6ZYS
	yrhbykh8mVaL7GEuMzZvgsA4KbdF9ZdSb9Y5dUB7sFGMFMvBMoCnsFbhkw+odLvYKVtnVMCF2MN
	/5H9Y8gz35JiFNOCE5Nppd+AGIAHPx19RxvOu2OifH5+sEUJJ7QgPnEjFz78ZuoXdUTkbZ2AqTS
	/Zjt79swLU9f0K6nvA9chYNCBIfh1DLRz95pVZKRNRaPeddGtRqWpvE3sM9oQ4tjj4YxAOZVEzO
	MMj8yBFFpiINaGNw62I6RxhAY+N94g6iLuEaGcRvbWgDaWA35QgVRcN6rzDLf5Z/iG7yxl1Ak0C
	s+I0zQryPuFn6J2OtSDUN2FOgK/Fjdvmp23SD+hYBnsnxO+jXPaDSgdm+SvFBBP6cylsKMqnGvV
	AJOWn0BSnllcjLp/44DGJhovXaoLgnS/Z8RpiQh07vttcz/PcvMMnEZRIDDDC9ibUbh/F3Nubkc
	3KB3uHd7rrkd1UIAcwDL/y4iV/32Z1QFYY1Y5tQPmf8csHRbS7N2LrmUvF3Ae6APOXb84V+v86J
	vqsOz9X7+DSF7Xw==
X-Received: by 2002:a05:600c:474f:b0:4bd:c336:88d2 with SMTP id 5b1f17b1804b1-4bdcf8bff47mr417535695e9.34.1798622056909;
        Wed, 30 Dec 2026 01:14:16 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.39.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm346351305e9.0.2026.12.30.01.14.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:14:15 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	D Scott Phillips <scott@os.amperecomputing.com>,
	Zaid Alali <zaidal@os.amperecomputing.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sean Christopherson <seanjc@google.com>,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v3 3/4] KVM: arm64: pkvm: Let the host emulate the vtimer registers
Date: Wed, 30 Dec 2026 14:13:46 +0500
Message-ID: <20261230091347.346701-4-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230091347.346701-1-haseebashraf091@gmail.com>
References: <20261230091347.346701-1-haseebashraf091@gmail.com>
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

The timer registers of a protected guest are not part of the protected
register set: the host already emulates its physical timer, and relies
on the virtual timer to emulate WFI. The AC04_CPU_14 workaround traps
the virtual timer registers, which pKVM turns into an UNDEF as it does
for any register that is not listed.

Hand these traps to the host, as is done for the physical timer, and
allow the workaround in protected mode. EL2 must then stop writing its
own copy of CVAL and CTL back to the hardware on each entry, which
would undo the emulation. Nothing changes without the erratum, as the
registers are not trapped.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/arch_timer.c        | 3 ---
 arch/arm64/kvm/hyp/nvhe/hyp-main.c | 9 +++++++++
 arch/arm64/kvm/hyp/nvhe/sys_regs.c | 3 +++
 include/kvm/arm_arch_timer.h       | 1 -
 4 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index 67afbcc..c5a51f4 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -1471,9 +1471,6 @@ static void kvm_timer_handle_errata(void)
 	if (has_broken_timer_cval()) {
 		static_branch_enable(&broken_cntvoff_key);
 		kvm_info("AmpereOne AC04_CPU_14, trapping the timers\n");
-	} else if (IS_ENABLED(CONFIG_AMPERE_ERRATUM_AC04_CPU_14) &&
-		   cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC04_CPU_14)) {
-		kvm_err("AmpereOne AC04_CPU_14: workaround not available in protected mode\n");
 	}
 }
 
diff --git a/arch/arm64/kvm/hyp/nvhe/hyp-main.c b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
index 0c023ee..9f24916 100644
--- a/arch/arm64/kvm/hyp/nvhe/hyp-main.c
+++ b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
@@ -594,6 +594,11 @@ static void flush_hyp_timer_state(struct pkvm_hyp_vcpu *hyp_vcpu)
 
 	/* A hyp vcpu has no offset, and sees vtime == ptime. */
 	write_sysreg(0, cntvoff_el2);
+
+	/* AC04_CPU_14: the host emulates the vtimer and owns its HW state */
+	if (has_broken_timer_cval())
+		return;
+
 	write_sysreg_el0(__vcpu_sys_reg(vcpu, CNTV_CVAL_EL0), SYS_CNTV_CVAL);
 	isb();
 	write_sysreg_el0(__vcpu_sys_reg(vcpu, CNTV_CTL_EL0), SYS_CNTV_CTL);
@@ -606,6 +611,10 @@ static void sync_hyp_timer_state(struct pkvm_hyp_vcpu *hyp_vcpu)
 	if (!pkvm_hyp_vcpu_is_protected(hyp_vcpu))
 		return;
 
+	/* AC04_CPU_14: the host emulates the vtimer and owns its HW state */
+	if (has_broken_timer_cval())
+		return;
+
 	/*
 	 * Preserve the vtimer state so that it is always correct,
 	 * even if the host tries to make a mess.
diff --git a/arch/arm64/kvm/hyp/nvhe/sys_regs.c b/arch/arm64/kvm/hyp/nvhe/sys_regs.c
index e5502d5..40fbb51 100644
--- a/arch/arm64/kvm/hyp/nvhe/sys_regs.c
+++ b/arch/arm64/kvm/hyp/nvhe/sys_regs.c
@@ -524,6 +524,9 @@ static const struct sys_reg_desc pvm_sys_reg_descs[] = {
 	HOST_HANDLED(SYS_CNTP_TVAL_EL0),
 	HOST_HANDLED(SYS_CNTP_CTL_EL0),
 	HOST_HANDLED(SYS_CNTP_CVAL_EL0),
+	HOST_HANDLED(SYS_CNTV_TVAL_EL0),
+	HOST_HANDLED(SYS_CNTV_CTL_EL0),
+	HOST_HANDLED(SYS_CNTV_CVAL_EL0),
 
 	/* Performance Monitoring Registers are restricted. */
 };
diff --git a/include/kvm/arm_arch_timer.h b/include/kvm/arm_arch_timer.h
index 97f7768..8a1bf35 100644
--- a/include/kvm/arm_arch_timer.h
+++ b/include/kvm/arm_arch_timer.h
@@ -167,7 +167,6 @@ static inline bool has_broken_cntvoff(void)
 static inline bool has_broken_timer_cval(void)
 {
 	return IS_ENABLED(CONFIG_AMPERE_ERRATUM_AC04_CPU_14) &&
-	       !is_protected_kvm_enabled() &&
 	       cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC04_CPU_14);
 }
 
-- 
2.43.0

