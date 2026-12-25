Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798197064;
	b=CBs/f47UbfthqAq9PjaVapMqLr02fCMLyhTFaQuhTRCP3zdTAPgnYQEEOxBJEYpP69nj
	 xaV+4if3MdmrVWeD8E8/KuBD74SmPY5ozqleO6XzI/d+5gk1W/Eaxbpvvw/LFP0GXLB+S
	 EjIC/DBiLrLO6y7BXSLNAEjKVuFGAYddFsSyYXNUIyEq0gkB4qJZD7R04FW823gK5J3/M
	 mcEviDHKtDjR6Jua4V8B1olj8sYTtjVp5+xwWA8XONRGqwtn5YQJlY1/eR9YWx5rIoV4d
	 xMMy0q1C+92q9O+BdKvUO+ZDBRQ6vFYph1yjNIpajS5vZeO0qCr/8A524yZu1IJKhaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798197064;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=K7RnWEVxGgEcKsHfmdxfk0OQsLgJt0/kjoCTCH/Qt94=;
	b=biwipqadjr4knQFJT/CgLOxY1YbfAw1VmBXGcaE8kpL9GGU4XVb9Vdy96bka0aJXcTPS
	 JgwRz1qNoERKDsggzQNChZ8loYfnK29KTjbS1P4jSLGSZdWpkMdbIlugnT3ykgemsfrJt
	 +85xbgMgqeGyk9oQ00mY6m+H4LbCt+VL8ROlMwKEQV9qeEYxyKORJSI42bNlfyPRNhEiY
	 K+heBK8QN+hka50FGzlzLjrzojWtrX3nWxTbV2zc3UFmO3GrA0r25u4GIUN8UEH5FLM5k
	 ZIbxUCfCysH6Bhq0LOVk+b5s6xjV0j6Fa4Zobe5YJp+irylK4hrPD8swq64XP9s3zrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=k1qUyLhT;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2FFE606A680;
	Fri, 25 Dec 2026 11:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2FFE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=k1qUyLhT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=K7RnWEVxGgEcKsHfmdxfk0OQsLgJt0/kjoCTCH/Qt94=; b=k1qUyLhTOMe/vPF93j7c9q5D7A
	2BppRw6SsZwwOmphaAJcz5jpKdC3dOQfuApfDAdxqu++bGcXss3ypwhsCFOecU4HDYNS/SUWc+Z9l
	4MwVgBsuAIoq/xghd8Tk5zBaic6+JUQdJcxJEwHZXCda49C2lb5ja91oy/r9gNvqhqbkxG+XkWwaI
	ukqydjvlEv4njT51NofaRjy1v3yTNSA/bJtHAbzpjNTkdW829QtlKXluAHa7K0hEpAZ9GynWoRCc1
	kppgpHF0srLUBYrrLbnxVKXSZkeQzb2OtgWg8MW/HJLseQzhO0Y+U/kJBVbKQ+k62LEfhKQx1lWFQ
	6g9nLjVQ==;
Received: from mailer.gwdg.de ([134.76.10.26]:37814)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh3CQ-009bVi-0v;
	Fri, 25 Dec 2026 12:11:02 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh3CQ-000000001Zq-116e;
	Fri, 25 Dec 2026 12:11:02 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 25 Dec
 2026 12:11:01 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <amirmohammad.eftekhar@cispa.de>, <amirmohammadeftekhar@gmail.com>,
	<kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <linux-kselftest@vger.kernel.org>,
	<shuah@kernel.org>, <yosry@kernel.org>, <jmattson@google.com>
Subject: [PATCH 1/2] KVM: nSVM: Reset the MMU when forcefully leaving nested
Date: Fri, 25 Dec 2026 12:10:44 +0100
Message-ID: <20261225111101.4098522-1-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1798194707.git.amirmohammad.eftekhar@cispa.de>
References: <cover.1798194707.git.amirmohammad.eftekhar@cispa.de>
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
Content-Type: text/plain
X-ClientProxiedBy: MBX19-GWD-06.um.gwdg.de (10.108.142.59) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

svm_leave_nested() switches back to vmcb01 without reloading the MMU,
unlike a real nested VM-Exit, which loads L1's CR3.  If L2 ran without
nested NPT, root_mmu still has L2's role and root after the forced
leave, and vmcb01's nested_cr3 still points at the root L1 used before
VMRUN.  KVM doesn't rewrite nested_cr3 since its own root is valid, so:

 - L1 takes NPFs on the root in vmcb01, KVM fixes them in L2's root and
   treats them as spurious, and L1 never makes progress.

 - If the root in vmcb01 was freed while L2 was active, the CPU walks a
   page KVM has freed and that may have been reused.  E.g. all roots
   were invalidated by a memslot deletion, or, with the shadow MMU, L1's
   root lost its last reference and got zapped under MMU page pressure.

Userspace can force the leave via KVM_SET_NESTED_STATE.  Reset the MMU
after switching to vmcb01 so that the next VMRUN loads a valid root for
L1.  This is also safe when called from svm_vcpu_free(), as the MMU is
already unloaded at that point and kvm_init_mmu() doesn't allocate.

Fixes: c513f484c558 ("KVM: nSVM: leave guest mode when clearing EFER.SVME")
Cc: stable@vger.kernel.org
Signed-off-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
---
 arch/x86/kvm/svm/nested.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
index 81d768ec8241..00444ef40bb7 100644
--- a/arch/x86/kvm/svm/nested.c
+++ b/arch/x86/kvm/svm/nested.c
@@ -1546,6 +1546,16 @@ void svm_leave_nested(struct kvm_vcpu *vcpu)
 
 		svm_switch_vmcb(svm, &svm->vmcb01);
 
+		/*
+		 * Unlike a nested VM-Exit, which loads L1's CR3 and thus L1's
+		 * root, forcefully leaving nested doesn't touch the MMU.  If L2
+		 * ran without nested NPT, root_mmu still holds L2's role and
+		 * root, while vmcb01 still points at the root L1 used before
+		 * VMRUN, which KVM may have freed since (e.g. if all roots were
+		 * invalidated while L2 was active).  Reset the MMU so that the
+		 * next VMRUN loads a valid root for L1 into vmcb01.
+		 */
+		kvm_mmu_reset_context(vcpu);
 		vmcb_mark_all_dirty(svm->vmcb);
 
 		svm_set_gif(svm, true);
-- 
2.34.1

