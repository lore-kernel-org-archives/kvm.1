Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191731;
	b=evljn++4WNJbkNNJy33LJGGcii+1Tb1H8RKUjaCQVQ4i/cHYNorxTM75oqixUI1jO6+O
	 CstI0eFCByh9Ew6hwfcP7KYsiY2wg/CHgy6bW7emVIAhaNioCNA3R165BArsZZrH4wOCE
	 WygPcq1adgrFWtkNpupdTZVa/Z2BnRsqlx8OSVJbJ4dX0PW4qGweTo1WXBgy70dgvMlb1
	 mu2tMgjItSYP5LResJWOKhrFbxcdcFs/UT58BqpxqLceqqnXIIp2xp+IZLj+f5pr0M1HZ
	 kdELTnAmrk1QJ1FivlzLKvKOyeLY6JN/SK3oTOZwj5idpU0MW7lOn3+QG3ThivqptFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191731;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=U3l05N99FHftR4gQwuK0o1wsbK/CNOx4knhDpb013Y0=;
	b=WHR6OCJ14GWzntpMBHDK7KrqEL/FJnJdatFYvsT36Dpp0uIn/HhEGoF+9jMH+H//3MEL
	 Fxaerw1NWaTF30Xs58IEvbZaKT8Ehq2uprwS5nOhLrv7crAMCG6DoacivxQB5GQkgnQNR
	 JRkz1sgbztEX95R7SBsGu6vtkydd5bSBLrXodHg2tl30yIHRHN20CB2XKvevUC6Gors9a
	 VQyGk7RGozEQ2uiEK6GdxyAbqmyvX2dFoL81Q6j2rZNl2Je4zRVs6m7UE1EnJkJp5AkwT
	 QwwuWqk6awG6bD+MHB0lI4KQrmIgJhrShJfaKUgjXwmjJF5YETVLA2SYHqRg8MfAvYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=ch3mtcPH;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8914606A33D;
	Fri, 25 Dec 2026 09:42:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8914606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=ch3mtcPH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:
	Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=U3l05N99FHftR4gQwuK0o1wsbK/CNOx4knhDpb013Y0=; b=ch3mtcPHw3NGNQqyVwGHoO8y5I
	SuPOw1+KdG57/maYl42Cm0aSmt7jcMh4UwHYGjTaEdRZJRt5HH0xjPO2JdXJxFJwT1I11RPn/KB7N
	hEOEGFTV3KgSD1YaMKaWyE/c55vbEBoE5apAioifZMm8PgCARXGHDVdssj+5eC3NHAB/T4r+so3SH
	xEIWttvZfwrz78O29QvE8M4kgbzCNBLbsVEn3wPsJY/Sul9J9HG5tWlaDXH9X8TKYei6QhTDnJGUf
	M/EMoG9irOokkKsQfsdhMMn5h1S+X81P2NAG7vzp1dqnJnlr4XBiSacZnnKyRDPM1fK7pz5ncryeY
	2DejJ43g==;
Received: from mailer.gwdg.de ([134.76.10.26]:53460)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh1oP-009aqD-0I;
	Fri, 25 Dec 2026 10:42:09 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh1oP-00000000Lam-0DEQ;
	Fri, 25 Dec 2026 10:42:09 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Fri, 25 Dec
 2026 10:42:08 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <shuah@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH 0/2] KVM: x86/mmu: Fix dirty logging of L2's page tables
Date: Fri, 25 Dec 2026 10:41:53 +0100
Message-ID: <cover.1798169403.git.amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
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

Hi,

If KVM walks L2's page tables and sets an accessed or dirty bit there, it
marks the wrong page dirty.  It passes the GFN that the page table has in
L2 to kvm_vcpu_mark_page_dirty(), but the dirty log is about L1's GFNs.
So the page that KVM wrote to is missing in the dirty log, and if the
other GFN happens to be in a memslot, that page is reported instead.

This affects both VMX and SVM if L1 uses TDP.  It takes an instruction
that KVM emulates for L2 and that is the first one to use a mapping, e.g.
OUTS or INS with a buffer that L2 hasn't touched yet.  If userspace is
live migrating L1 at that time and nothing else writes to that page table
afterwards, the destination gets a page table without the bit.  I've only
tested the dirty log itself, not an actual migration.

Patch 1 is the fix, patch 2 a selftest.

Tested on an i7-1355U, and on a Ryzen 5 PRO 8500GE in a VM, i.e. with the
patched KVM running as a guest of another KVM.  The selftest fails 3/3
without the fix and passes 3/3 with it on both.  The other x86 selftests
give the same results as before, also with npt=0 on the Ryzen, and so do
kvm-unit-tests' VMX and access tests on the i7, with and without EPT.

Thanks,
Amirmohammad

Amirmohammad Eftekhar (2):
  KVM: x86/mmu: Mark L1's page dirty when setting A/D bits in L2's page
    tables
  KVM: selftests: Test dirty logging of A/D updates in L2's page tables

 arch/x86/kvm/mmu/paging_tmpl.h                |   3 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../kvm/x86/nested_pt_dirty_log_test.c        | 126 ++++++++++++++++++
 3 files changed, 129 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/kvm/x86/nested_pt_dirty_log_test.c


base-commit: 692aec42b44998269c8c70b6160b127308bc9114
-- 
2.34.1

