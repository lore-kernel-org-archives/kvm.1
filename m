Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014484;
	b=F/dfrR+wWLecU3Z544Wln6S12bi6EMyyk7o1dr0xaf5oxWSpgovAo0BAiIxBpmrG97wU
	 WeJbjmV8b/R55I0Dfq0i1+QNyLDTfOlGx08YMCA82QQJBgC46bQNVYvBUlppR/tS9Z5zr
	 A3t/4w1IjMKhhfSNB+CAopIaU+KTe1CLt4tQ8UAN2OQ2+ZAlBkEQ0LTbZrLfNqgEgwxq2
	 Us4oD4omoGE3SzP4gdr4+UukWZk5sw86tZ/w0P0SFiJrW4XyGfh6uqg62i+ffsJuwdCdn
	 foNCOZQAYS3AOqaswuMN4AtPFZgNDtfey6MMcwkNSA0nH5cTF7bCuHHbfODBBY1VYxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014484;
	h=DMARC-Filter:DKIM-Signature:Cc:Subject:Content-Type:Message-Id:
	 Mime-Version:Content-Transfer-Encoding:To:From:Date:X-Lms-Return-Path:
	 X-Original-From:X-Mailer;
	bh=CvZwY7XOkr+yFehZRLG2QR2EpiyStOa18Y1plnaORAs=;
	b=cqQ1tamPaYMxB2F9j0TEhXaeSL4fRdJUKRckNvnaA7yRWVqJNOJkBFUKJ4mnqR8S2YLd
	 7c5Oz/sCyGORSzBknwAGz4wQWjrN6LLz+c1Mpcgx8hiZ9via7xENfsMBZO9NL6IlAMj5n
	 2RhcloYZSwwMWpxe4ifXubVU14iEmhPuUsAnR68kPb+InRUgFxTrPoxkgjI+tJuLpK+D/
	 pfojzeiqN4hQqS9C1RMefjjVOkMHrZchqPsA3KFApgHjEmw7pPJtz5RyOsDu+oKxQ0JMw
	 V6MIhv/Dw79LABwliaxuw1/K/+Q5NCn06fojIlfRiThBFt1h9utZQRI4jBI/7Pl4new==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=b8jsfcFe;
	arc=none smtp.remote-ip=209.127.231.115
Received: from va-2-115.ptr.blmpb.com (va-2-115.ptr.blmpb.com [209.127.231.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA43A606A333
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 08:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA43A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=b8jsfcFe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798014478; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=CvZwY7XOkr+yFehZRLG2QR2EpiyStOa18Y1plnaORAs=;
 b=b8jsfcFeCaLhNs5JyQoIp5kyGCZWywpNUdhngZEY5tw/CCqTokfpaOGZoxRpsjCCUGnqKx
 hYCoi4pwWQPf6hJRpR6iZKSUt/zA3fBVHMmR6Rn9Kp4bTCgtu+3R7kcHiyMIukk0WRJOfy
 r6XH9hiWAtxk/WS/J9Qhc49q5Ptold3TbBUo7iUXkUyi0SUTy2qZ57dsLnHRIzJIZZIL2d
 MkkWkfMWyh7eM2qWGh49nop+q5UqRxfdhH8eTTjAK9TixOj3uxspmwgyrc1isQLntb8QOQ
 Jz3YN9MAAW/hhlt3VuG2Ykv2Fquq6/ONgoIHB/AZzTrDPGnmaVAweiTEf/gKOQ==
Cc: <linux-kernel@vger.kernel.org>, <pbonzini@redhat.com>, 
	<seanjc@google.com>
Subject: [PATCH] KVM: nVMX: Reset stale GUEST_ACTIVITY_STATE on nested VM-Enter
Content-Type: text/plain; charset=UTF-8
Message-Id: <20261223082702.515766-1-liwenbo.liwenbo@bytedance.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
To: <kvm@vger.kernel.org>
From: "Wenbo Li" <liwenbo.liwenbo@bytedance.com>
Date: Wed, 23 Dec 2026 16:27:02 +0800
X-Lms-Return-Path: <lba+26b2b860c+6b03a7+vger.kernel.org+liwenbo.liwenbo@bytedance.com>
X-Original-From: Wenbo Li <liwenbo.liwenbo@bytedance.com>
X-Mailer: git-send-email 2.49.0

vmcs02 is allocated per L1 vCPU and reused for every L2 vCPU that runs on
that vCPU; when L1 switches between L2 VMCSes with VMPTRLD, vmcs02 is not
context-switched.  prepare_vmcs02() does not write vmcs02's
GUEST_ACTIVITY_STATE, so whatever hardware saved on the last VM-Exit stays
in the field.

When L2 executes HLT with HLT exiting enabled, hardware takes a VM-Exit and
saves GUEST_ACTIVITY_STATE=HLT in vmcs02 (SDM 27.3.4).  If L1 then switches
to another L2 vCPU before the next hardware VM-Entry overwrites the field,
and the new vmcs12 has activity state ACTIVE with a CPL3 guest (SS.DPL != 0,
e.g. an L2 vCPU whose last VM-Exit happened in user mode), hardware rejects
the VM-Entry because SDM 26.3.1.5 requires that the activity state not be
HLT when SS.DPL != 0.  KVM reports this to L1 as KVM_EXIT_FAIL_ENTRY with
0x80000021 (EXIT_REASON_INVALID_STATE, qualification 0).

sync_vmcs02_to_vmcs12() intentionally derives vmcs12's activity state from
mp_state, since VM-Entry into HLT is emulated in software and hardware vmcs02
is not authoritative for that path; keep that.  But prepare_vmcs02() must
not let hardware's stale HLT leak into an entry that requests ACTIVE.
Reload GUEST_ACTIVITY_STATE=ACTIVE when vmcs12 requests the active state,
and leave it untouched for HLT/WAIT_SIPI so those states continue to be
handled as requested.

Observed on an Intel nested setup with L1 running multiple L2 vCPUs: the
failing entry had vmcs12 guest_activity_state=0, SS selector 0x2b with
access-rights 0xc0f3 (DPL=3), while vmcs02 guest_activity_state was 1 and
the previous L2 exit on that L1 vCPU was HLT.  Hot upgrade / migration of
L1 makes the L2 vCPU context switches denser and reproduces it more easily,
but the underlying race is reachable during normal nested execution as well.

Fixes: 6dfacadd5858 ("KVM: nVMX: Add support for activity state HLT")
Signed-off-by: Wenbo Li <liwenbo.liwenbo@bytedance.com>
---
 arch/x86/kvm/vmx/nested.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -2905,6 +2905,18 @@ static int prepare_vmcs02(struct kvm_vcpu *vcpu, struct vmcs12 *vmcs12,
 
 	kvm_rsp_write(vcpu, vmcs12->guest_rsp);
 	kvm_rip_write(vcpu, vmcs12->guest_rip);
+
+	/*
+	 * vmcs02 is shared by all L2 vCPUs running on this L1 vCPU, and
+	 * hardware leaves the pre-exit activity state (e.g. HLT after a HLT
+	 * VM-Exit) in GUEST_ACTIVITY_STATE.  KVM emulates VM-Entry into HLT
+	 * in software, so clear a stale HLT when the new vmcs12 enters the
+	 * active state; otherwise hardware rejects the VM-Entry if SS.DPL!=0.
+	 */
+	if (vmcs12->guest_activity_state == GUEST_ACTIVITY_ACTIVE)
+		vmcs_write32(GUEST_ACTIVITY_STATE, GUEST_ACTIVITY_ACTIVE);
 
 	/*
 	 * It was observed that genuine Hyper-V running in L1 doesn't reset
