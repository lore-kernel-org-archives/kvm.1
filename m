Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625328;
	b=wzcrqdPPuDYy4JTeruL/ghfScVW7Qr73zSCGNSQiVJLqXlABCZqxYVYbj3wV0qzZtFlO
	 PQx2GlwOOmTTxpFpHKemxocissBQqLDiYx1fEG47PwJ8w2pYsJM4u/CpVUF3IpDWS0Emw
	 ooBmqubtFuBaxm+YrtPetM/1FcDe2aQDVw4oi24eTSLRR7bEu6b5/qkIkfV4bva8ke1i6
	 pP2b1rmbC2p1HqJ9/EuULlax/lDplSozd6vgCjw0zU5A8dKd5O3x1yTDkG6MSTURh4z6M
	 ImHKuW0pRbTOoXxriXOPg3SjJsrvvdvQmNiJHsa6JMmOdWQzXToZMQO9jFk/PqvsqQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oQ/o50HcYj1tPv8Itc7NTWjqLmgrg4EOXJoXW++5hBs=;
	b=XgANmhNsSP+ECCEbtS2O5pJ5aGDmmaRsBpn+sge6RzoLz6FhmrqxiePUh0/A0rDjEE4m
	 VJ/o79wQ5G3yVTqOro+U0svFhcMOzH5RPyovDEPSf4P3SgxgGjyIfkIQmHuN7BwTdQ3gZ
	 C63De9NewKYeoC5UBbaQf6IL8nDDVbA43LU3kz+LjEv/+lm9oF6qFK9IyOz4xs5hMVmwl
	 zQJ1K1J1uRZxZp0QbIxpfV0m1NIBwpErPVp5hWf/9BM/BiLB26X6XZxvCIsas3uA8fWE/
	 LOiVm+s46nx5R2Jqh2FDVnq/Z8GNCSlNzWEe8PigJL0xY8kOcDQdVg52/JCFd+ythhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OfXAUg/6";
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49275606A31F
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 06:35:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49275606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OfXAUg/6
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-386e226acaaso1300772eec.0
        for <kvm@vger.kernel.org>; Sun, 06 Dec 2026 22:35:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796625327; x=1797230127; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oQ/o50HcYj1tPv8Itc7NTWjqLmgrg4EOXJoXW++5hBs=;
        b=OfXAUg/6ch4H5cdz6ixVcDfnVg4hCs1ilcz+I9WBGsTcHHqXANTe6BO4iRqK4taf4s
         HKc+0V0EBPTaH2WCpLZP5bA7uRCGtatdIrXG4ZBoBk0VcGG6rgry3qhe9lBLoHzK9Cbt
         xI3m1EN3ejJ7Hd/IMYnVGGS1dS2KvdS0NDKB43gJ3svkNxDmWRDq1cft1iAynJVpxY3F
         F+898MtWRuxC5s3lJplJ9ma9pIuXiM7vxLY+GdMMvfqW1Acq+zFbYsojxFLY0njQJsWz
         jWAdmKUeS8HNEGnKQ9/sdXEQdGovrszKcGO9t8MoY9+k5cNEB0obdjCLHPqn8YlF9nze
         uNzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796625327; x=1797230127;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oQ/o50HcYj1tPv8Itc7NTWjqLmgrg4EOXJoXW++5hBs=;
        b=svuHSfbS4fFxo8m0pmh7ctNesrtpDgBdejFNcwSj9EzmzJXWZ7FUJWKldkpol9hvA6
         JQhCCeLIAphIKadMyvervTzyqhImlPPVcUIHAjSBlyzq6YeABjzQX4LpM7mo5Xjyt5uT
         g9A4I7t+ex3+PUuustwa7FE6l9NnePBE7JoyYTGvuzPsltGQkwC99Bpvy5nyckOeoZTv
         3/XF8qOKrsVD6K/NfQHDHHUZZt7kLGiL2PB+Q7ifLNAf4G+k8y3l3kCbOH2ituHrapFp
         Et9+u8PW4G3b0CldRyHQRvcKrMbv5FVvIUyh2kbUjmXRlNvOKQuQFs47hm6wFDki+uos
         c62Q==
X-Forwarded-Encrypted: i=1; AL+hErGo3HY2qwtFGSr0sHajrsj5ms1St4oZXLZbgPy9/h9EfNstYPe2KfLeXEMwYlfWy/UeY1s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTDFduANYP0aCZEDB0l3TaGJByUgqQDI3pGCbdPfhLHYjqXnRA
	bAtxGf1Jd73qIUNXxHVSVhUJIeD3xkh1cd/IbuBYZt9aeMNuWHV1KrZt
X-Gm-Gg: AZFdTZcaPmJgduUXOvgZCMuxqtynvt9qCZeNrmqWi8VaVatz6YRDB9a4U3snOVS71w9
	8IW9d12x03YNnUlL/1lfKutVxuWnqYjX53Kp6FZNNxp8bvCqyOs/bbBAwTpG+/KHI0DwpfeQ+dQ
	jZLWXv16GXjeRaydCtvzDa52xSnMbrQ3VVoVoZjwV8upfAcCnkO4SNHSApMIK0hl7sQhivXeCLq
	K0ZoQ1XnlQItvc5Z5LYMIfN7aBsdb2wrF8z8I8eT33ojQMysmYjbMSz57syPyuvB/OJLnUlBHjX
	qSmS5Gi1XWtfsdb2ArgAmPOe0xZn2ioPqwoFZWqdL4Pa7Fkw7ULRviSPywoX2XM0YW7yj6M9E6d
	uHdUh8Zn2HDbRstMqpyOH1pA5qsdKa5KwDOBOdR58Aw30fKKu1IwXij4gqTcGfBJzQiEc5vI2fg
	9vUdtvvDqHylJ6EJo2B9FPzyN4ksk+1xCpn5/58Ld5OlmW5Yp+wdIeDg7uNPdu98HAJc2JjOd5J
	+92/Hq3O0ScyiOTASO0MvnEcuIJMmp9zuiBROu85WsVH4v34JeYU43PQ08d1v4y3VM+gwW8i2dJ
	4RbBP3PMeyDyWlWkT4R+sLkmWMrLFBnp89IXJo+6M354rOr9GlLjI4pfBZnLOfRgS7Uwj4VNfsJ
	0pjhUuzw=
X-Received: by 2002:a05:7301:c009:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38751fc4070mr9096860eec.1.1796625327264;
        Sun, 06 Dec 2026 22:35:27 -0800 (PST)
Received: from zihui.lxd ([137.132.212.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm42889309eec.19.2026.12.06.22.35.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:35:26 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] KVM: nVMX: Add missing guest-state checks on nested VM-Enter
Date: Mon,  7 Dec 2026 06:35:19 +0000
Message-ID: <20261207063522.3605425-1-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Three guest-state checks from SDM Vol. 3C (rev. 093) 29.3.1 are missing
from nested_vmx_check_guest_state().

Patch 1 adds the canonical check of the guest's IA32_S_CET. The CET
consistency checks were meant to cover it but treat S_CET like SSP. The
hardware still checks the value on VM-Enter of vmcs02, since KVM loads
it unchanged, so this only moves the failure to the consistency checks.

Patches 2 and 3 add the HLT checks: SS.DPL must be 0, and only some
events may be injected. Here the hardware cannot help, because KVM
emulates the HLT state of L2 and never loads vmcs12's activity state
into vmcs02, so L1 currently gets a successful VM-Enter where the
architecture requires a VM-Entry failure. The injected-event check is
the TODO suggested in [1]. The v3 series [2] adds other activity-state
checks to the same function, so these patches may need a trivial rebase
on top of it. A 2019 patch [3] had similar HLT checks and was not
merged.

Changes in v2:
- Patch 1: check IA32_S_CET for canonicality in
  nested_vmx_check_cet_state_common() and drop the host's separate
  check, which it makes redundant (Sashiko).
- Patch 3: check the injected event only when a nested run is pending,
  so that KVM_SET_NESTED_STATE does not reject an L2 that executed HLT
  after an injected exception (Sashiko).
- Patch 2: unchanged.

All three are compile-tested only (x86_64 defconfig with KVM_INTEL, W=1,
no warnings, each patch built on its own). No machine with VMX was
available, so none of them was run, and there are no kvm-unit-tests for
these cases yet.

v1: https://lore.kernel.org/all/20261203053449.25917-1-youzih27@gmail.com/

Assisted-by: Claude:claude-opus-5-5

[1] https://lore.kernel.org/all/atqDVkHjdJ2iF9Uv@google.com/
[2] https://lore.kernel.org/all/20261022215146.233479-1-amirmohammad.eftekhar@cispa.de/
[3] https://lore.kernel.org/all/20190819214650.41991-3-nikita.leshchenko@oracle.com/

Zihui Guo (3):
  KVM: nVMX: Check that the guest's IA32_S_CET is canonical on VM-Enter
  KVM: nVMX: Reject nested VM-Enter to HLT with a non-zero SS.DPL
  KVM: nVMX: Check the event injected into the HLT state on nested
    VM-Enter

 arch/x86/kvm/vmx/nested.c | 52 +++++++++++++++++++++++++++++++++------
 1 file changed, 44 insertions(+), 8 deletions(-)


base-commit: cbe54fc3462b3949ab27b9ae81fb9ddb509040c7
-- 
2.43.0

