Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019351;
	b=bqJ+jhg6NhMyBzj4OVYQuHZL5v1FUJho8TU+3YhlntOhDM0+/dsOLSsyPJKfyjGr6QZO
	 6kEeD+zOaXaYEVau3taJJP5gveKsBMqJDlZABWE04iwl2kHB14itcNmuOZ4PJ31yQQfxH
	 FFpeniwVfso3wXX2cWz/6MFCVN4kYZmIjfXGhmuMjVfe1DJMZeghx4x7nl9fVDb32JHpT
	 5n9TrzHEDTZIesJWHy0n6mkctgHmMbv4SYyNEEef1ts9BowplpXIHe/ZLUXI6sj7QbGH6
	 NyCDWqkFfwL0RXaueBwq/IRVYOYdAR5WxOFvvr4OINo8W94wPZvuSm52ZucKRaceVxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019351;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-FangMail-Miltered:X-FangMail-Envelope:X-FangMail-Bounce-Flag:
	 X-FangMail-Outinfo:X-CLEAN:Message-Id:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=bLEKByAFIASMBU5HS2UnNXlrjjPPtEFPIZCCHgxHwyE=;
	b=dFWcLp0+oQEpwFjTXQfRb4TRCOAu4K/L/pSX7U4BVd0Aj6jbDu2Mc34vyr1pJaQIdi1W
	 /vi+NNTHnwkWrn4IEJ5k18DE0LrVKfIGjz3wPTvfy6thGJ8UgOeUceTq5rU8hHBxZtNpi
	 LfKm4Ht41Tyi5yVl5nZqIBLALjx/g2tMn4ha7QJJ7cS2ZQxnFeWo4WgZCsTcXvkMxx/ST
	 KQCzc/toTIM38L0r70lw35c9nS+aajp2k5f5GYy+sn/dGBrM6AMhtdeHSzTu3KHpaEFTL
	 fu6NQfJlvSazqCB7wi0msdqyM5hUcDTSfEkFk0RLMH2wTH01HQ+68dxjRAfJ0f5y8EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8721E606A32C;
	Mon, 30 Nov 2026 06:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8721E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jdDKT17hlznVp1;
	Mon, 30 Nov 2026 14:15:41 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Daolong Zhang <dlzhangak@isoftstone.com>
Subject: [PATCH] KVM: VMX: Check data segment type and TR/LDTR descriptor type in __vmx_guest_state_valid()
Date: Mon, 30 Nov 2026 14:15:40 +0800
X-Mailer: git-send-email 2.48.1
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
X-TLS: YES
X-ENVELOPE-SENDER: dlzhangak@isoftstone.com
X-SOURCE-IP: 221.226.109.28 unknown Mon, 30 Nov 2026 14:15:41 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B0D148C.003 by FangMail milter!
X-FangMail-Envelope: 1796019341/4jdDKT17hlznVp1/6B0D148C.003/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1796019341.6B0D148C.003
X-FangMail-Outinfo: 1796019341/6B0D148C.003/4jdDKT17hlznVp1/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1796019341.6B0D148C.003.4jdDKT17hlznVp1@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B0D148C.003/4jdDKT17hlznVp1

According to Intel SDM Vol. 3C, "Checks on Guest Segment Registers":
 - For DS, ES, FS, and GS, if the segment is usable and the guest is not
   in virtual-8086 mode, bit 0 of the Type field must be 1 (accessed),
   and if bit 3 of the Type field is 1 (code segment), then bit 1 must
   be 1 (readable).
 - For TR, the S flag (descriptor type) must be 0.
 - For LDTR, if LDTR is usable, the S flag must be 0.

Currently, data_segment_valid() does not check the accessed bit or the
readable bit for code segments, and neither tr_valid() nor ldtr_valid()
checks that the S flag is 0.

When is_unrestricted_guest(vcpu) is false (e.g. unrestricted_guest=0 or
running a restricted L2 guest), __vmx_guest_state_valid() falsely
reports such segment states as valid and leaves emulation_required as
false. As a result, KVM attempts a hardware VM-Entry that fails with
EXIT_REASON_INVALID_STATE (causing KVM_EXIT_FAIL_ENTRY for L1, or
reflecting a spurious VM-Entry failure to L1 instead of synthesizing
EXIT_REASON_TRIPLE_FAULT when L2 state is stuffed via RSM or
KVM_SET_NESTED_STATE).

Add the missing Type checks in data_segment_valid() and the S flag
checks in tr_valid() and ldtr_valid().

Fixes: 648dfaa7df2d ("KVM: VMX: Add Guest State Validity Checks")
Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
---
 arch/x86/kvm/vmx/vmx.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index cc75feec05da..f14cb9b6f4db 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -3877,6 +3877,11 @@ static bool data_segment_valid(struct kvm_vcpu *vcpu, int seg)
 		return false;
 	if (!var.present)
 		return false;
+	if (!(var.type & VMX_AR_TYPE_ACCESSES_MASK))
+		return false;
+	if ((var.type & VMX_AR_TYPE_CODE_MASK) &&
+	    !(var.type & VMX_AR_TYPE_READABLE_MASK))
+		return false;
 	if (~var.type & (VMX_AR_TYPE_CODE_MASK|VMX_AR_TYPE_WRITEABLE_MASK)) {
 		if (var.dpl < rpl) /* DPL < RPL */
 			return false;
@@ -3900,6 +3905,8 @@ static bool tr_valid(struct kvm_vcpu *vcpu)
 		return false;
 	if (tr.type != 3 && tr.type != 11) /* TODO: Check if guest is in IA32e mode */
 		return false;
+	if (tr.s)
+		return false;
 	if (!tr.present)
 		return false;
 
@@ -3918,6 +3925,8 @@ static bool ldtr_valid(struct kvm_vcpu *vcpu)
 		return false;
 	if (ldtr.type != 2)
 		return false;
+	if (ldtr.s)
+		return false;
 	if (!ldtr.present)
 		return false;
 
-- 
2.48.1

