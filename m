Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191731;
	b=b+nv0F2t+8aIUSH22AwJdDt93qPLEgM67weL42wLMs+qHTdnwgaGg9Y+6155aSe7QLjf
	 UNydV/k6OVF7HfF2BjN3UiuzicwlflVcivx9EqmMcy11dqBR4khOeAnJe9ah713Ph28Lr
	 wEwc2wNyjKdwsgav9xLuTS83eII/T4GUPTWIt9YrhXgT6yyjfLbj7JBRb9icl1nWCvmjA
	 /vFbZT5Si+DtTTDRYtSu4/ClZgFe9ONUYPlmDrCm3D7YRCCI4XCrQUs7RLBj+14X2sR8J
	 kum9mR3owvdezdmNyX48KQ+2/6XQ2Vlj+XbxCgnP4XyBDfTTyPRJCx/JotUF63xYf5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191731;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=CLY8vNjrC6g9idTwGwvvvj/3adrILISKRJ9gxqiJq3c=;
	b=npAoKUw7ivPOtl1CTBkiiK9z3dxlu3Uqzjqt+Kj9gwLfgiT+Cyq69dlHz1LwNlfvTXiL
	 stAgbGz/oek7qklS263I26K6CCD01dnj0o7pSvSUCNUJBPHeyNGnZp8HhCV6UCnaq93Lb
	 Es/hVpofXPdHBjkzLXBviDRqBJg7UgtRYZSMcFUA2jYk0H8RYxfa+e7W8o3FEz1Marzbx
	 cpwgB0ikVTzS3nBDb/iL25WDr6b4f3X4AwM5VFFuDJ8V1vdmMmP+4cUFlNUoY4F2OFuDN
	 +09Jbf5Rzx1NHJ1tX1q4djEN6X/qL/Uz2YNNhGoaAXhHnU8sTi6Lu5U+A7PYvdIKhwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=OTfE1deC;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24DB2606A337;
	Fri, 25 Dec 2026 09:42:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24DB2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=OTfE1deC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=CLY8vNjrC6g9idTwGwvvvj/3adrILISKRJ9gxqiJq3c=; b=OTfE1deCbJzCxRsitQ6ZqzVz1n
	DJMDvSY7eoyMpE/oxegWhxNkDInzNRMjLMJF0Idk313IVKMSVkjwqgWCQf/Y0+joZrMAAKoXb0/fO
	1dYATY8poCrueOx+ZmK5tJ0jZiBjjKF6sNWs+/EV3mdM6Ofx9JIe14Ey7dQwmcuOT60UA4uZFS+P5
	XqXl5QzDE2MAqm3K2JVbMS2afoNF1hTcrb16nDmKgELdMYOmYl+xkSgyF26GphbdXi4xJn57WxKW1
	KJ9O1hevrN94ybWl82FQGh7KCwrfjdza0sPgH74t+9P/dLWIC2ztPhmhR+nmOPGe7Ih/cgStLR8oj
	d07Ms3JA==;
Received: from mailer.gwdg.de ([134.76.10.26]:58470)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh1oP-009aqN-1q;
	Fri, 25 Dec 2026 10:42:09 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh1oP-00000000Lat-2CbL;
	Fri, 25 Dec 2026 10:42:09 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Fri, 25 Dec
 2026 10:42:09 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <shuah@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH 1/2] KVM: x86/mmu: Mark L1's page dirty when setting A/D bits in L2's page tables
Date: Fri, 25 Dec 2026 10:41:54 +0100
Message-ID: <20261225094208.4018486-1-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1798169403.git.amirmohammad.eftekhar@cispa.de>
References: <cover.1798169403.git.amirmohammad.eftekhar@cispa.de>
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
X-ClientProxiedBy: MBX19-SUB-06.um.gwdg.de (10.108.142.71) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

Record the GFN in L1, not the one in L2, for the page tables that KVM finds
when it walks L2's page tables, so that the correct page is marked dirty if
KVM sets an accessed or dirty bit.

If L1 uses TDP, a gPTE of L2 yields an L2 GFN.  KVM does translate it to
read and update the next gPTE, but passes the untranslated GFN to
kvm_vcpu_mark_page_dirty().  Unless the two happen to be the same, the page
that KVM wrote to doesn't show up in the dirty log, and an unrelated one
might.

If userspace is live migrating L1 at that point, the destination can end up
with a stale copy of L2's page table.  E.g. if the page that KVM wrote on
behalf of L2 isn't marked dirty there, L2 may discard its contents.

Shadow paging, the other user of table_gfn, isn't affected.  It walks
tables whose GFNs are L1 GFNs to begin with.  The tracepoints for setting
accessed and dirty bits now print the L1 GFN, i.e. the page that is being
written.

Fixes: 2329d46d213d ("KVM: MMU: Make walk_addr_generic capable for two-level walking")
Cc: stable@vger.kernel.org
---
 arch/x86/kvm/mmu/paging_tmpl.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/mmu/paging_tmpl.h b/arch/x86/kvm/mmu/paging_tmpl.h
index 939a10fc11107..d282050cda305 100644
--- a/arch/x86/kvm/mmu/paging_tmpl.h
+++ b/arch/x86/kvm/mmu/paging_tmpl.h
@@ -401,7 +401,6 @@ static int FNAME(walk_addr_generic)(struct guest_walker *walker,
 		if (KVM_BUG_ON(walker->level < 1, vcpu->kvm))
 			goto error;
 
-		walker->table_gfn[walker->level - 1] = table_gfn;
 		walker->pte_gpa[walker->level - 1] = pte_gpa;
 
 		real_gpa = kvm_translate_gpa(vcpu, w, gfn_to_gpa(table_gfn),
@@ -411,6 +410,8 @@ static int FNAME(walk_addr_generic)(struct guest_walker *walker,
 		if (unlikely(real_gpa == INVALID_GPA))
 			return 0;
 
+		walker->table_gfn[walker->level - 1] = gpa_to_gfn(real_gpa);
+
 		slot = kvm_vcpu_gfn_to_memslot(vcpu, gpa_to_gfn(real_gpa));
 		if (!kvm_is_visible_memslot(slot))
 			goto error;
-- 
2.34.1

