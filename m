Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698124;
	b=YLl9onKD2In52wKDpCpSfb/FGBC3BP0BogsSv+XFXQE9eRZf2hGZ8E9NNxEwlLiYrdNb
	 jgWT6kvIl+lNy6H2YJSkcv5I8YAsdTk+HOxze1iqgnT/GParKfM84w0Zt3zocpFUjpRLw
	 sjwVLFu66pOXLVWxFyOLIjMLx7r5VXqWVOx33ySlyr0z9/MU9Co9sqQtzLuVBgn4rrTZc
	 APbJik5NcLzsX6n3fJthvhHnWc2VHBFvjKU8uOeb7uyaI4bw3dReQxS5g9zllffqpo+y0
	 Gqt4eC1HE3frfwkOfd3X7Ai9fp6jICqKoFiCgDjmcRralnrIITPxlyl8JVejqyMyJmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698124;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=lFwXvdlx4vruqIn1ZnMNCNoK0ntIP0VDzojLQz9cmk0=;
	b=2ThLwNQYbpYw+bfch0LvSLvyjWqOBiRo5kyH+6O7nec/PvMXSgvw95pFXI2ST5nH205Z
	 KAG6zPxI6y/XyeDFJUxMEhtwVmbP+ZCcXXprDkVDkxS1ghhndWQPpz9UWpaOFLhcpyWMF
	 so1bOoZFleW1xi9ZXG4NpzoqUHvsVFAcuzXmGNNGZGBoZCxxbpQPSDm0WsI0EiuYavyng
	 raes+iBuPwC6Fu1PAmPaIIbSHy8stK+r5LjMuGPCVO3hl9FaRsYAI2OHWd68CRzckm7d/
	 7E85RxziATSClYanHJJxM9EvO4WFwTSFkYwFRenw4aUiFHHKbMoDas20kQlF2/6jGIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=YlouBku7;
	arc=none smtp.remote-ip=115.124.30.100
Received: from out30-100.freemail.mail.aliyun.com (out30-100.freemail.mail.aliyun.com [115.124.30.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB62D606A31D;
	Tue,  8 Dec 2026 02:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB62D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=YlouBku7
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796698120; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=lFwXvdlx4vruqIn1ZnMNCNoK0ntIP0VDzojLQz9cmk0=;
	b=YlouBku7lyxo4i8UeAJu34g/XbIYbDYlNOBjSsk5q6B0Cq5D4L0bknhdxtmaPuRo6w3Qvw/rNGFhD0otVPf+Dxv0Jrj0gwAPfDD5WHq7K0sRERG9uN5NjUbPyP1O1xDAQJEmjjRHMwRukSNVpxWb3Fy63FKntHe6/XL6Auiwf1M=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R461e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=weichen.chen@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XGeTcpL_1796698118;
Received: from localhost.localdomain(mailfrom:weichen.chen@linux.alibaba.com fp:SMTPD_---0XGeTcpL_1796698118 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 10:48:39 +0800
From: Weichen Chen <weichen.chen@linux.alibaba.com>
To: Sean Christopherson <seanjc@google.com>
Cc: Weichen Chen <weichen.chen@linux.alibaba.com>,
	kvm@vger.kernel.org,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	x86@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	srutherford@google.com
Subject: Re: [PATCH v3 0/2] KVM: x86: Fix stalled descriptor table accesses to MMIO
Date: Tue,  8 Dec 2026 10:48:33 +0800
Message-ID: <20261208024833.29590-1-weichen.chen@linux.alibaba.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <axa_nCiyy2RwQGs_@seanjc-mac.roam.internal>
References: <20261207060851.53832-1-weichen.chen@linux.alibaba.com> <axa_nCiyy2RwQGs_@seanjc-mac.roam.internal>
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

On Mon, Dec 07, 2026, Sean Christopherson wrote:
> On Mon, Dec 07, 2026, Weichen Chen wrote:
> > Fix stalled LGDT, LIDT, SGDT, and SIDT accesses when their explicit memory
> > operand maps to MMIO without a backing memslot
>
> Why?  What is the motiviation for touching code that is technically broken, but
> is almost never used in practice and has been "fine" for years and years.

We ran into this while doing bare-metal vs. KVM differential instruction
testing and auditing how KVM's emulator routes memory accesses (*_std vs.
*_emulated).

Specifically, in an out-of-tree isolated-memory setup where protected GPA
ranges have no accessible backing from the guest's perspective and are
terminated as RAZ/WI in KVM's emulated MMIO path, LGDT/LIDT/SGDT/SIDT
initially bypassed the emulated path via *_std.  Once backing lookups were
rejected for those GPAs, negative test cases executing LIDT/SGDT in CPL0
with IRQs disabled hit the X86EMUL_IO_NEEDED return without an MMIO
fragment, stalling the vCPU at the faulting RIP and triggering guest SMP
IPI soft lockups.

Checking bare-metal Intel Xeon (6982P-C) against an unclaimed UC physical
address showed that hardware retires LIDT (loading all ones) and SIDT
cleanly without trapping, whereas mainline KVM livelocks the vCPU in the
same way on any GPA without a backing memslot.

Agreed that no normal guest OS places descriptor-table operands in MMIO.
It seemed worth sending upstream mainly because:

1. Routing the explicit memory operands through *_emulated matches the
   intended *_emulated vs. *_std split in emulate.c, and ctxt->dst.valptr
   + common writeback() avoids the on-stack desc_ptr lifetime issue that
   commit 129a72a0d3c8 ("KVM: x86: Introduce segmented_write_std") worked
   around.

2. Setting NoAccess on LGDT/LIDT and dropping read_descriptor() is a net
   cleanup (-17 lines) that also eliminates a redundant generic
   segmented_read() on every emulated LGDT/LIDT, even for normal RAM.
