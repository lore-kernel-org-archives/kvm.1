Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623753;
	b=ogYjpPNwvKxFGlNRt2jZETDOaBsOJZ/JtTqKHVUqtVo4B6kYFdEF8gxJOHZqXQVp78Ci
	 evX8U+0mpXPdI8/f4ELBSA7hGcS2x3yoyjMnXuZ4XgRFQzdRlisd1SA1TUeBqoZDg8amY
	 p3F7zB80Ri3VQ48CqD2z7A7MF0RZVO7S9b1F+oJcH4dtZqTyLfdR8SOxNnRhrRiCUSnYz
	 0FW9oMyCpjaAWLVzkuI6oCrOqF+OYJRBl3av+XT5Qo+TrxSUOOKklk4Ewms6wnRHR/EZD
	 GrhAygWhJ3GGBzvBfF+ZdqgUe1kiP+Snifs0tfZgRrICbmbk1lLnWfwdDbpq6zeE/uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623753;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UEgL1659vr2gMNDIx93A/Fq8LeeJ++N7xQGldzf5cdw=;
	b=Y4P1fTt73CHI3AlCn5hQI7UwSEKkm36yMrih7aWZSEmHKC0h9E0qCD8Rfe0/kJYpwfFY
	 xoA0r8ATDyTWHYZgmytdy2o9LtatPkw0/EOHvfD9eOXY5slJCbm2kaodIAdS5JmgaQf9F
	 26xERM5LSYgLafcjNb7XIlk0nFklFlH6V8XEvgTT21pFo0ZBm4g1tWggBchrQ5wbtVLHg
	 aAcJcOaLBfNUfjVpmNG2acmvxQXoX3mGM2d0aUVfMTBCToousDAPsEidJF4uO+SNcUzIN
	 K1L9OluhDbNy8c/2OKZvfYHqKbTfhdL6I681argBm44ZOsFOPApyxi8Mx/Vfo/4ykIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=D3NbqVeT;
	arc=none smtp.remote-ip=115.124.30.118
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B00AA606A31D;
	Mon,  7 Dec 2026 06:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B00AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=D3NbqVeT
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796623746; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=UEgL1659vr2gMNDIx93A/Fq8LeeJ++N7xQGldzf5cdw=;
	b=D3NbqVeTS7EoZtmWzK/xXbYxI5s/3Xlp9NVWB2nPd3n1SxZyfO57oM9oQqdxBL8kxY9AVmTOCBNPyFDWiUOp6+6CShvSE/cjSy+KmljxqqjTjBMcUQF5dGDtu150wDsLKGG+bcXJdQppuwxakcBkCmdRq8461kBofpWlkmUakrM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R241e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=weichen.chen@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XGOCzIx_1796623744;
Received: from localhost.localdomain(mailfrom:weichen.chen@linux.alibaba.com fp:SMTPD_---0XGOCzIx_1796623744 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 14:09:06 +0800
From: Weichen Chen <weichen.chen@linux.alibaba.com>
To: kvm@vger.kernel.org,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Weichen Chen <weichen.chen@linux.alibaba.com>,
	Shuah Khan <shuah@kernel.org>,
	x86@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	srutherford@google.com
Subject: [PATCH v3 0/2] KVM: x86: Fix stalled descriptor table accesses to MMIO
Date: Mon,  7 Dec 2026 14:08:49 +0800
Message-ID: <20261207060851.53832-1-weichen.chen@linux.alibaba.com>
X-Mailer: git-send-email 2.55.0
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

Fix stalled LGDT, LIDT, SGDT, and SIDT accesses when their explicit memory
operand maps to MMIO without a backing memslot, and add KVM selftest
coverage for descriptor table MMIO and segment-limit faults.

Currently, LGDT and LIDT read the descriptor via segmented_read_std(), and
SGDT and SIDT write via segmented_write_std().  When the operand has no
backing memslot, the standard accessors return X86EMUL_IO_NEEDED without
queuing an MMIO fragment, stalling guest execution at the faulting RIP.
Switch LGDT and LIDT to a single segmented_read() with NoAccess set, and
stage SGDT and SIDT in ctxt->dst.valptr for common writeback().

Patch 2 extends set_memory_region_test to cover same-page MMIO for all four
instructions, a cross-page RAM/MMIO LIDT operand, and a 32-bit compatibility
mode LIDT segment-limit #GP(0) prior to any userspace MMIO exit (natively
and with forced emulation).

Changes in v3:
- Rebase onto current kvm-x86/next (c1b9315f601c).
- Replace the open-coded linearize() calls and read_emulated() in
  em_lgdt_lidt() with a single segmented_read(), dropping the unused
  base_addr variable and preserving 32-bit wraparound when the segment
  limit is 0xffffffff (Sashiko).
- Include the KVM selftest regression test as patch 2/2.
- v2: https://lore.kernel.org/kvm/20261119055747.23819-1-weichen.chen@linux.alibaba.com/

Changes in v2:
- Read the whole LGDT/LIDT operand in one emulated read instead of
  splitting same-page limit and base reads, avoiding a second GVA
  translation after userspace handles the first MMIO fragment (Sashiko).
- v1: https://lore.kernel.org/kvm/20261119032912.94364-1-weichen.chen@linux.alibaba.com/

Testing:
- On Intel VMX/EPT (LA48 and LA57), 64-bit LIDT and SIDT probes reached
  the following HLT with the expected data for RAM and MMIO operands.
- Isolated emulator tests on the rebased checkout verified one saved-GPA
  lookup and zero software GVA walks for same-page MMIO loads, 32-bit
  wraparound at 0xfffffffe/0xffffffff when lim == 0xffffffff, and
  #PF/#GP(0) delivery before any userspace MMIO exit.
- Six KVM selftests passed (including the updated set_memory_region_test),
  and eight kvm-unit-tests suites at a2891d9528ef reported 445 passes,
  five skips, and no failures.
- Both KVM_INTEL and KVM_AMD built cleanly with CONFIG_KVM_WERROR=y;
  runtime testing used Intel.

Codex and Antigravity assisted with the emulator changes, selftest,
review, and regression testing.

Weichen Chen (2):
  KVM: x86: Fix stalled descriptor table accesses to MMIO
  KVM: selftests: Cover descriptor table accesses to MMIO

 arch/x86/kvm/emulate.c                        |  37 +---
 .../selftests/kvm/set_memory_region_test.c    | 195 ++++++++++++++++++
 2 files changed, 205 insertions(+), 27 deletions(-)


base-commit: c1b9315f601c33327f94f1bd104b88265432421d
-- 
2.53.0

