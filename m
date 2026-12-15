Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350489;
	b=LDAmwGjwgXX/pdcV9JcYfxEXJVJlTIOBtNE0rixe0xIcG98cZzxt9B6/3pzLKgR8PTzT
	 O7rq0TNU6dvLFlnLYfUvsZn/GeZZyzko4xF45sLS1jSqfI+opONfPRAZd+9jHVzeFhf+z
	 OPll0Ryc4WHGfzzISjVpTWXUlDQy4FFWEa2PGOuPykv4kh0PtwycNvaOt+4Ljs+2kljCo
	 SsAc70lUir3+9XsFY1P40KpFac/lqKHsCEc+q/4z5J8cO34i6shGtK2zktMdJ4Pn6Igcl
	 abtEhChmJRa4dHnZZIdNYqWJPfvKYjhMtWuQJy6oEPmCrKslTnqUN+ZjF5zrr+TaEGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350489;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=b+RKibMCflQzyt5+FV0yITylKO6t9zDrOvdBxV8egU4=;
	b=uURZTwMZHMjV+k6bh1f6H4W101k+UqPcRc5Rj2zDrANlbwdRstMdrycVlZWWWXqcvjyE
	 ST3QtL4yys91L9as2xAQDHJ0MbQIUQ0HB9RtpTvTnr+wNCipIEtdSumoI10vxpSZSkRO6
	 gELIT7H+e2vvyWhGImdyQV4iPdXyMx6G8bS2m+6rXkW8dxinztAuy9NxN2SOf12sw+K2y
	 weWNuZMpeG6YyxuE9k29WNfS9RgJkwgfM+W0KE2uS9nMMswp31FWuF+ktiCYNZnk07SEi
	 ybjoXRU0ZvLcdPEd9TXpi7cefKMdT4OZ0lVfUZcNhywZM1LBesU6F+lf1ULfBTmzBxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ppsIHlBa;
	arc=none smtp.remote-ip=95.215.58.200
Received: from mta1.migadu.com (out-200.mta1.migadu.com [95.215.58.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA811606A324
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 16:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA811606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ppsIHlBa
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=i6GmONF+INNM2M8MGVSJCaMzTcTx1rnnlSNI/snS4gE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797350485; v=1; x=1797955285;
 b=ppsIHlBanbKDrCemrCTFxybM1JoCPWlPnGO5GmcElcpxPjkPEt4rX5ubgxi20gg0fG44Qvtt
 Gl529FTboFKgG+5wRhSXGX5fgk6acEfD8CrBz9xhnVto8kr18/JqCT1C+dC28oQ4ZR04sNcyAUX
 zrZui9LANNkR9d79kPG68joQ=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 809ee4b1f988114f;
	Tue, 15 Dec 2026 16:01:25 +0000
X-Mizu-Trace-ID: 809ee4b1f988114f
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH 0/9] riscv: sbi-sse: extend SSE testsuite coverage
Date: Tue, 15 Dec 2026 17:01:06 +0100
Message-ID: <20261215160117.254207-1-clement.leger@linux.dev>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While testing the SBI SSE KVM implementation, some gaps in the SSE
testsuite were found. This series tries to address them by adding
new tests:
- ENTRY_PC/ENTRY_ARG readback after registration
- sstatus SIE/SPIE save and restore across event handling
- multi-attribute write error ordering and atomicity
- enable/disable/unregister state machine error cases
- complete() no-op behaviour, run for each event in the loop
- all reserved/platform event ID ranges rejected with INVALID_PARAM
- SSE events masked at boot on all harts
- lower-priority handler resume after higher-priority preemption
- resume at handler-modified INTERRUPTED_SEPC (divert test using a
  small assembly stub in riscv/sbi-asm.S)

Verified with QEMU and under nested KVM with the RISC-V SBI SSE
implementation.

Clément Léger (9):
  riscv: sbi-sse: Check ENTRY_PC and ENTRY_ARG attributes after
    registration
  riscv: sbi-sse: Test sstatus SIE/SPIE save and restore across SSE
    events
  riscv: sbi-sse: Test multi-attribute write error ordering and
    atomicity
  riscv: sbi-sse: Test enable/disable state machine error cases
  riscv: sbi-sse: Test complete no-op when event is enabled but not
    running
  riscv: sbi-sse: Test all reserved and platform event ID ranges
  riscv: sbi-sse: Check that software events are masked at boot on all
    harts
  riscv: sbi-sse: Check lower priority handler resume after preemption
  riscv: sbi-sse: Test resume at handler-modified INTERRUPTED_SEPC

 lib/riscv/asm/csr.h |   1 +
 lib/riscv/asm/sbi.h |   1 +
 lib/riscv/sbi.c     |   5 ++
 riscv/sbi-asm.S     |  28 +++++++
 riscv/sbi-sse.c     | 174 +++++++++++++++++++++++++++++++++++++++++++-
 5 files changed, 206 insertions(+), 3 deletions(-)

-- 
Clément Léger
