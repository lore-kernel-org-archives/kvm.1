Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695157;
	b=oJJBvT0HcHvcLgaKhU44rHUEq+AnpMsuHyzuoH1Dqlkkp2s0F3Ydy54nWVH1c4cRRv1Q
	 X3qDjAPDpdXj5QJ+eRKWzteWfW1lyjVPdWkDJRNAmyzabSIyxVWMfXjWUgx3nngcMBd7d
	 q7TeoU5tJe3tuoNoKi3U+2U9evsaPfMfDlpgioGahqNq2mVrjpLc0DOBt8TzFjfpa64kj
	 nAbhRnAeB1dBkpFJkhswnnIz4zjokQldisucTjBtEkvTjriQr0YgBLQQbJBWJWCZF0uc8
	 ZmA9wG7LjMwHD8Pv8bn8vRNpxeUn0UvX13+6M7Nt7TCv/+yxYQE7//o/pBKImNF7M2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695157;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=Eku42Qmc/oOaH7Ab98rwX4qp7FOVG/MjSdFoNVsBx4s=;
	b=17sEowZ7Wjd5/ExFJe54zn2RoFzxzuxnLHj21XaPQmXeW6K3o7iPNOYXMFtE4211MGwi
	 jou+RbWGx0WIi3R+sw53Nz2kJb8dkxyvMarcUYKTNureq4IPjkMunOO4YODehK8TpE+pg
	 JRFNVZHFPUtvRMV1xk22P8csTmiYVVPcaE7H+l1pinP7A2YBt5DwgO5QZl6fuD6G/BxTV
	 uLkL+sdg0Edj3P8daQhP0zug0hn7/4sm+t4W1zc26CKmS7wuk3TMGXWLoWeQMOTI6N7QN
	 A3kaTeTKXEW+n+Pk/Jso6llyHE1EY/MY8TN8DUxXfLrQCPEJo/W87sMuEAV6wLyWMwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=BWr+J25G;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E477606A32F;
	Sat, 19 Dec 2026 15:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E477606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=BWr+J25G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:
	Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=Eku42Qmc/oOaH7Ab98rwX4qp7FOVG/MjSdFoNVsBx4s=; b=BWr+J25GW5vKJiFYYWNxfuQ0vw
	rYG61uZNMJfG+gn3NBry7y55Lbux6y8WYPjMhssWwK/vCUYbf0tkqgwl2kZd81yzewbsv+mNcq1ta
	lSdXRgko+0geX48/NeA4ZQPoqNSTY5IwmWE8qiZqAADOSiXfvsArSPOEXZbvi5oT+YOxDE423uwx/
	Zh4xPidv2flpDG+oe0Ocoup+kacf7dQLPcbvEqS9YwCs1zROO3UtAzGKEn83ZJBPvmvnk/WHL3E0M
	F3sVVNvqmBB7j1tXP4EOQj97HFMGP3k8fJq/5mTYfVFt4Xc4Zg9tw9MdQ3VA4HlIT0H8NgZrMLHJj
	ejg2iEWg==;
Received: from mailer.gwdg.de ([134.76.10.26]:60196)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xewcz-007ZD1-3B;
	Sat, 19 Dec 2026 16:45:45 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xewcz-0000000027r-3xH3;
	Sat, 19 Dec 2026 16:45:45 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Sat, 19 Dec
 2026 16:45:45 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <shuah@kernel.org>,
	<linux-kselftest@vger.kernel.org>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH 0/2] KVM: x86: Accept CS.L=1 outside 64-bit mode in KVM_SET_SREGS
Date: Sat, 19 Dec 2026 16:45:33 +0100
Message-ID: <20261219154535.4082048-1-amirmohammad.eftekhar@cispa.de>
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
X-ClientProxiedBy: MBX19-FMZ-07.um.gwdg.de (10.108.142.66) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

Hi,

KVM_SET_SREGS rejects CS.L=1 when the vCPU isn't in 64-bit mode.  But a
guest can end up in exactly that state, and KVM_GET_SREGS returns it
without complaint.  The CPU ignores CS.L outside 64-bit mode, so the
guest keeps running fine, but as long as it stays there the VM can't be
migrated or restored from a snapshot.  QEMU, for one, exits when it
can't put the registers on the destination.

I ran into this when restoring snapshots in my test setup failed.  There
are three ways to get there:

 - nested VMX: L1 enters an L2 that isn't in IA-32e mode but keeps a code
   segment with L=1.  The SDM only constrains L (together with D) for
   IA-32e mode guests, and KVM doesn't look at CS on nested entry.
 - nested SVM: L1 runs a 32-bit protected mode L2 with CS.L=1, which
   nested_vmcb_check_save() accepts, and so does hardware.
 - RSM: rsm_load_state_64() takes CS's attributes from SMRAM without
   checking them against the restored EFER/CR0.

The check came in with f29810335965 ("KVM/x86: Check input paging mode
when cs.l is set"), back when the emulator picked 64-bit mode from CS.L
alone.  These days everything that interprets CS.L checks long mode
first (init_emulate_ctxt(), is_64_bit_mode(), kvm_set_cr0()), so patch 1
just drops the CS.L part and keeps the EFER.LMA check.  I didn't want to
clear L on save or RSM instead.  The bit isn't a don't-care: enabling
long mode with CS.L=1 #GPs.  Patch 2 adds a selftest that goes through
whichever of the three paths the host supports.

I tested on v7.3.9 on an i7-1355U (RSM, nested VMX) and on a Ryzen 5 PRO
8500GE (RSM, nested SVM).  The selftest fails without patch 1 and passes
with it on both, and set_sregs_test and smm_test still pass.

Thanks,
Amirmohammad

Amirmohammad Eftekhar (2):
  KVM: x86: Accept CS.L=1 outside 64-bit mode in KVM_SET_SREGS
  KVM: selftests: Test the sregs round trip with CS.L=1 outside long mode
