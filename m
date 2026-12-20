Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795647;
	b=TUs5iWF+3PUvIrCDB3NsNO3l0I+v1/jJDq94sjl1Z5yzyp/nifMya7dJTr3ROxufpFuJ
	 j8PdvCiituCNZ2mBZoGhL/kv+Xr5d/wx2gF/SpOC8wFP2MdKBllVL99JE9XCWo6Fgx4wB
	 TvFY2wNTOmFjO8EXCC1ZTSppJ7jq/kzHQ932r0/lACZ1J3j+5Kr59y9TlMmwFRbupbXqd
	 TVnP+NB8lPF0L7Tbzpw0VO9n9qB86ehDcAigF0CZ2AcrisiznrSvQPUphhXdwEp4yvw3w
	 q8+hB7eTnx578iWsAcZrTLwkkcz6HyxwG8Iy/oJBkQCNN2Kp7u6ZBWjlt3lK1QPWMvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
	b=lnnCKnEVKhWdm/jVhZlMXoQ5tIH6vdKxJtIgKnExHDeVSaQXXW1usMBqYKLhOT+OqfoZ
	 yU4LNsmKozDTd9k4PeguMgQtQU5yXFgC/kE+d7ziSsSZE+PbeuEUII1T4Leaf/IRHoh7P
	 BRqkrNfuBMQfMdHExMME7wTb0jEvrq/6M1voMVDA1bGsdT6Cm/w2nMvFLVQrYod0YeJGW
	 Bzkr1d5nU6NJFPgbJFtZeFGxw21f5aKFDz6BJM7Tg/+07hOOPcmCHOHyOm0e8jG49KO6U
	 8yly5wesVVOSl4tHYqu7wNcVXSv1qlcmLjaGfIOT8O6s/R6omnkoqDHoA+QlMfOKsNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txe7kBUk;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8AE606A339
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 19:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E8AE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txe7kBUk
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94c91e29ebaso499924485a.0
        for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 11:40:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795645; x=1798400445; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
        b=txe7kBUk2BxVPlj9KN2jwZ3clvRqKVWnIdBwBou3uZB2p5SdxixEHNJBSBBk8N/nkf
         YG07LmRTe1tw1JchdYa2kX2ElIKZb3mraSC6YfucZHPCVgjmUjLAEalbVGqHSvTJqNSj
         Pq9SMdNFkbtPi4DVKrbeFCeNa6VpatuK4AsDmMSO89mwmtUWjG7wes89nxVJ2p9ZSFWO
         rA3ENqRlksFkCGT6WlcODuh6Up7zXulOIGAOIzJ8mR+RjlYGRO1YqxIPKhLtUDEOwb/t
         ITx1EdRoMsylj08sv9Pf95DjhTdENKMi2M+cyTseSlQbFHDLKSXSsbbfJTu6u2k9jQvG
         HD7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795645; x=1798400445;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
        b=VQNr0kAQS2u0aF8RisSfUtkmpBOyzmHtVFZQUvJYsA7tIy70h/b7hxPxEiXlqKUSmr
         guuBLmfReg5ELLzH7STA0c3Wb5piw4m9McUk8WxgE65iZISXTYNySpjbNtlODHVmXN11
         d1+rwg8s4sa3M4mVkTIzb7tjA/mhu0JZXmyE6R1ECObcIfC8p+ZdSAYSr12BPqyEULft
         P7HYdlN4xMHH7Q6Um83YFLQD20fG1lgwc6ofFIEfekcZeZ31s+yXF9WCOmENui/qEdiA
         CrIP4y27VxXjYRsy0Uglw9JbVcDxwNYzIj0vlEAqvSnlc8ryKgs16ED2FTq04J4ATTD4
         rrLQ==
X-Forwarded-Encrypted: i=1; AL+hErHda3jScTDP/5BifdMhl2sZUBF0vJMXKXnY++c1mhqA3lEQ06rwvbCvLr1QKGobiyt0jCw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwosP45uud4sL+CheX6RlwufTb3YC/r7nuo/vBBuksw8RklEbS
	cDKSWVrvALYVJboS3znpbOGYNHVvjAakCaNxk7oF9au7IZw1mSI2553H
X-Gm-Gg: AZFdTZcqi5QcRim8k+Nt88/A7mDvZJFn+ngTcyv/PPKssJEv5unDqA00+ziPeVr86jR
	sw4GMKeU7veocs5qKAiqCf9QDgzMCimtJC58RAfHF8jp8+LHdPimNa5m+OqAAHDaDn5LYKUHzfx
	xKpCHoT+6oNZf8EynZN3iILZW+k9Nt2BJHeIs5apFiztu48fe2l/4S1GLjSyR1mKIlNRjO+aqhs
	QXkxPEQe/umM0BVQwhJvz2FLGgY9X/baDxCXUDxVGHW6d4QdP5c1x3j/OlzSddIPTVnyRStUmyN
	VJ4lxyAXtbCeIj5PKy9g+mduBcigS+TNcbcAIprixFBb9Rsve+D4NIv/ZfhXpG+k3CBQ0aV55F5
	SAOsI4Xq5xHJzBtKw2NRX3bYQlZXARdiBe2OqIQHCVCs0gGRmJ4Bjy4B7WoQF+QyD49N2Ejpyge
	zeAuvHwOXAU7jMXZsd5vcmZ4j30bLtHw1Z6PSWMOSdTcQnqRl5o2C6u5REdZIcQfN/cSezoTR0l
	1BJ9YZhX2lndroLDiqjwTx16bG7FK6FCWj1lK2eWz/lTeBA8p1m8kHTfFYVY0UXDhAM8XpQcA7A
	yZIShqQAj/k+8O3zsLCfCTfDaIfOyJOxmpRcTd/CMHSbA0QZyYpUZiGBZnnLMem5ozgc8G0HfZA
	qJjRAcNPR6N9/2jzHA5WukkfuDg==
X-Received: by 2002:a05:620a:538a:20b0:94d:ae2d:8a49 with SMTP id af79cd13be357-9520b3fccdbmr603919285a.39.1797795645312;
        Sun, 20 Dec 2026 11:40:45 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cfb0sm397556285a.13.2026.12.20.11.40.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:40:44 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v3 1/4] KVM: VMX: Report event vectoring error on EPT misconfig
Date: Sun, 20 Dec 2026 22:40:35 +0300
Message-ID: <20261220194038.58967-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220194038.58967-1-ndokutovich@gmail.com>
References: <20261220194038.58967-1-ndokutovich@gmail.com>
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

handle_ept_misconfig() treats any non-zero return from
vmx_check_emulate_instruction() as handled and returns 1, causing KVM to
re-enter the guest without clearing the pending event.  This regressed in
commit 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in check_emulate_instruction()"),
which made vmx_check_emulate_instruction() return
X86EMUL_UNHANDLEABLE_VECTORING when emulation is requested while the CPU
is delivering an event and the emulation type includes EMULTYPE_PF.  If an
EPT misconfig occurs on an IDT access while vectoring an exception, KVM
re-enters the guest with the event still pending, immediately takes the
same EPT misconfig exit, and loops in KVM_RUN without returning to
userspace.

Do not shortcut through KVM_FAST_MMIO_BUS when
vmx_check_emulate_instruction() returns X86EMUL_UNHANDLEABLE_VECTORING;
instead fall through to kvm_mmu_page_fault().  This lets
handle_mmio_page_fault() resolve stale or zapped MMIO SPTEs first, while
an active MMIO SPTE reaches x86_emulate_instruction(), which prepares
KVM_INTERNAL_ERROR_DELIVERY_EV and returns 0 so KVM exits to userspace.

Fixes: 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in check_emulate_instruction()")
Reported-by: weibeu <deepakrajko14@gmail.com>
Closes: https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/vmx/vmx.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index af52568b551b..a6724fcbb6ee 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -6009,16 +6009,23 @@ static int handle_ept_violation(struct kvm_vcpu *vcpu)
 static int handle_ept_misconfig(struct kvm_vcpu *vcpu)
 {
 	gpa_t gpa;
+	int r;
+
+	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
 
-	if (vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0))
+	r = vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0);
+	if (r && r != X86EMUL_UNHANDLEABLE_VECTORING)
 		return 1;
 
 	/*
 	 * A nested guest cannot optimize MMIO vmexits, because we have an
-	 * nGPA here instead of the required GPA.
+	 * nGPA here instead of the required GPA.  Skip fast MMIO if
+	 * emulation during event vectoring is unsupported and let
+	 * kvm_mmu_page_fault() resolve stale or zapped SPTEs first; active
+	 * MMIO SPTEs reach x86_emulate_instruction() which reports the
+	 * vectoring error.
 	 */
-	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
-	if (!is_guest_mode(vcpu) &&
+	if (!r && !is_guest_mode(vcpu) &&
 	    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
 		trace_kvm_fast_mmio(gpa);
 		return kvm_skip_emulated_instruction(vcpu);
-- 
2.43.0

