Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798197064;
	b=RXOTk2qbJ+XxOZGtjc+/cbeSH8xmKX6SDNv9BbtkYqMyRXI7nr7IGed+T2FXDlTFjbq8
	 kjQ7UNoDPcm9O7q9gaFK5O2AxP+MoVsDhRP0y7xFsRoV0nJupH0YLIt3oqsvNLHF7dlha
	 QY3XwJWz9XliMn+dCNCR6s9uOvP+z0kckM6Du46+2qPeTGmMm1/doB9EWhrW7r/VBHH8P
	 nJU9PEog6hITQP+86vM5EJZRoQwJhHegc3mUV9t6EcrRcon9PcwtzhyvBQQrE2FEsmwoj
	 01k8LgVsjoGc6RM/zZgp1xgCsRwCysUyb81fvSVU5j7VeuYkkHAZhGCVctACVtuYq5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798197064;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=8iBtARhXUjnCsFDWlIi5XbEE/R5cCcATzobLNpH4lV8=;
	b=jyvDnlky3viE2Rni1qzNpVUU5gpYNKzXIL42D6PwlqxbvkRvwxKFGQOoFNq1P1gQgWKM
	 AlmJF+1zRsctT/ixD2kMYcReAfJVWbcLqbHzYupr1P6INQKaxghe9EKtyMk3+VR6ma51m
	 f5X8Mxw2r6mOMIaOUsDiKTFQafFE0OER+kR6kJRjDD1Fpg1sHovGmN+pWlaMo8sbD3n4M
	 YdYn+MF1Kh/kBLqymZ0KFO6WcZ6dKSa82eb0baJU2U8ZMI7tYGCKys3J+phJZ6NWNeN+j
	 IJOIT4gsXd/moHrHL/OnM9lnd0eRq08xIl9LlUFM8wQ+FpBTAi0P6+dyGxBp8vb5xLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=R5B5wyOf;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91989606A320;
	Fri, 25 Dec 2026 11:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91989606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=R5B5wyOf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:
	Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=8iBtARhXUjnCsFDWlIi5XbEE/R5cCcATzobLNpH4lV8=; b=R5B5wyOfWYing6yCeykHmP6oiS
	Rhgsu/aPmSOgZ/+DJSOnhBymPPkwnZ48KQzmmercwee8yXAC3Q92nHGMqSbxmpBQn8fUhFC6Hxm6V
	5CpbcKyfQujdbgOjDr24auotwvHf37loVovFAj36Fs8E1Qm4W4ZsM5+XfOpgCDijX2SCU6AbsyCar
	xtWS6fkqavAexDLQjBpUk4vVgaOUCKybCVDbTW6ddFUAyz72lWE78Ub9AcTTXOQza0MK7qV6RF/oM
	NMjzomP0QtPMAtE44WuJed7PeWGw4CAUqHsDnKJqA7A7Goc0JdSQsyOq4AdVRf4P9i8fvGEQr2w6T
	dRw3dW4Q==;
Received: from mailer.gwdg.de ([134.76.10.26]:45057)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh3CP-009bVc-2U;
	Fri, 25 Dec 2026 12:11:01 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh3CP-000000001Zl-31Eh;
	Fri, 25 Dec 2026 12:11:01 +0100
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
Subject: [PATCH 0/2] KVM: nSVM: Stale or freed NPT root for L1 after a forced nested leave
Date: Fri, 25 Dec 2026 12:10:43 +0100
Message-ID: <cover.1798194707.git.amirmohammad.eftekhar@cispa.de>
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
X-ClientProxiedBy: MBX19-GWD-06.um.gwdg.de (10.108.142.59) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

Hi,

This is the on-list version of a series that I sent to security@kernel.org
on December 19.  Sean asked to move it here.  The patches are the same.

svm_leave_nested() switches back to vmcb01 but doesn't reload the MMU.
If L2 was running without nested NPT, root_mmu still has L2's role and
root afterwards, while vmcb01's nested_cr3 still points at the root L1
was using before VMRUN.  KVM thinks its current root is fine, so it never
writes nested_cr3 again.

In the simple case L1 just livelocks: its NPFs get fixed in L2's root,
KVM sees them as spurious, and the CPU keeps faulting on the old root.
If the old root was freed while L2 was active, e.g. because userspace
deleted a memslot, the CPU walks a page that KVM doesn't own anymore.
KASAN doesn't notice, since it's the CPU that does the walk.

Userspace can force the leave with KVM_SET_NESTED_STATE.  L2 clearing
EFER.SVME was another way to get there, but bc45c91a154c ("KVM: nSVM:
Synthesize #GP instead of SHUTDOWN if L2 attempts to clear EFER.SVME")
closed that one.

Sean would rather send svm_leave_nested() through nested_svm_vmexit(),
which also fixes other bugs, and Yosry plans to work on that.  I'm posting
the small fix anyway because it's easy to backport.  The bug is in all
stable trees since v5.8, where the call has to go after
nested_svm_uninit_mmu_context().  The rework can simply drop it again, and
the selftest should be useful for the rework, too.

Tested on a Ryzen 5 PRO 8500GE.  The selftest fails 3/3 without patch 1
and passes 3/3 with it.

Thanks,
Amirmohammad

Amirmohammad Eftekhar (2):
  KVM: nSVM: Reset the MMU when forcefully leaving nested
  KVM: selftests: Test the MMU after a forced nested SVM leave

 arch/x86/kvm/svm/nested.c                     |  10 +
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../x86/svm_nested_forced_leave_mmu_test.c    | 175 ++++++++++++++++++
 3 files changed, 186 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/x86/svm_nested_forced_leave_mmu_test.c


base-commit: 692aec42b44998269c8c70b6160b127308bc9114
-- 
2.34.1

