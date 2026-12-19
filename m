Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797657897;
	b=4L1Uqzh1WPCTUrZi1o9r08+eSGZlO0JrpbQmemACswcqii8AA/zN0koYSiExRvGHr9Ak
	 j3XGF9S0dZrE/Fa2ypCU5lSlt1d5B7qcmZMyr2I2Jot+U2H4hfbtPLpmZ4dFX9t5WkfPg
	 Me6Z4kS2cVvMiMdqSXFPiTGZfJFoiE7MApYaOGvmeTNNTgadV5jciQfnyBlkj5l+L02dt
	 VG/ZSqbCR+w8U/OH/1AfiArh9YzZwz1/oWbss0vGbCZ3uTooHJHvpQk9H+9hXOeEjgJdM
	 YEsap+icK8Bslnwq5dzjdfpKpAUckQZugUnQFMmT7lROjDLY9NslAWoQ0n1kZ+Nei1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657897;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ud7uiuuMieUhHhRaY7cLu6sNe7HJszqIHEifA0K2rcM=;
	b=DwVzud8InpWjHkyBoG9giPZ+eU2I5AAdYBSBbpndsQP/DhrWiJwI/HTrEGE4pTaZ4ZAP
	 JwfnGVeUqEibpP4yMINNFcB8zwV3aSWDo/H7QkIIncCnZoEJTIrlUNkp62mYxa04kBYIU
	 slVXtJbOVlaatB+L4wNu4FPUQ9H8ph0XcsbGKdjitxnjs1dkf1aWECMayF4aneslmDHYo
	 rYaFea3egwcZjZIXX2QR5vG7xb9rw77kHRSAzowXiDdkiNOumZDaf778VFxZfl0M9KHSG
	 Gjwp5SGuCH7XseFcRVx+4It+cNfkSL53AdLIkBXjtHebisDXb7SRsWF370UkR8o5v5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=b2VhbrUl;
	arc=none smtp.remote-ip=95.215.58.89
Received: from mta1.migadu.com (out-89.mta1.migadu.com [95.215.58.89])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E84E606A32D
	for <kvm@vger.kernel.org>; Sat, 19 Dec 2026 05:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E84E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=b2VhbrUl
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=rKxgnm4UJABFHz1K1HPNexj1wFfbC1DhTyelrXOogp8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797657893; v=1; x=1798262693;
 b=b2VhbrUl6E6Tgx8d39DSLa93Fdxf+oo/o4g/FGHF4qJ9vWaU//77P6E5KXNn/casAdHxO6Sv
 R2mDApL3TwNGQFiZziWr+vBG51B4qL61SfVV2uIL/PR1dE0O9dKbntiaoEGr8ilR2AiC7C0tv8B
 98/EC/z4Xyyd+SHX75ZpX/0c=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 78a7675e3d5dabd4;
	Sat, 19 Dec 2026 05:24:53 +0000
X-Mizu-Trace-ID: 78a7675e3d5dabd4
X-Migadu-Flow: FLOW_OUT
Message-ID: <fb4b177e-92bb-4d63-bddb-8dda260c7516@linux.dev>
Date: Sat, 19 Dec 2026 13:24:49 +0800
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: cui.tao@linux.dev, WANG Xuerui <kernel@xen0n.name>, kvm@vger.kernel.org,
 loongarch@lists.linux.dev
Subject: Re: [PATCH] LoongArch: KVM: Don't write emulation results to $r0
To: Haichen Wu <970308389@qq.com>, Tianrui Zhao <zhaotianrui@loongson.cn>,
 Bibo Mao <maobibo@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>
References: <tencent_AB5D379B053955DCEF6A55923421DD276B05@qq.com>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <tencent_AB5D379B053955DCEF6A55923421DD276B05@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, Haichen,

在 2026/12/18 20:16, Haichen Wu 写道:
> The LoongArch register $r0 always reads as zero and writes to it are
> discarded. KVM does not follow this when it emulates an instruction: the
> results of CPUCFG, CSR, IOCSR and MMIO read emulation are stored in
> vcpu->arch.gprs[rd] even if rd is 0.
> 
> The guest entry code does not load $r0 from gprs[0], so the guest still
> reads zero from the real register. But gprs[0] keeps the stale value,
> because nothing clears it except KVM_SET_REGS, and KVM uses it as the
> operand of the instructions it emulates later. For example, after
> "ld.w $zero" from an emulated device, "st.w $zero" to a device writes
> the old load result instead of 0.
> 
> This was seen with a clang-built Android guest kernel on QEMU. Tracing on
> the host showed the virtio-pci driver executing "st.w $zero" to select
> feature word 0, while KVM passed non-zero values such as 0x21 to QEMU.
> The driver then read the wrong feature bits, and virtio-gpu came up
> without 3D support. A load into $zero is what a compiler may generate
> for a readl() whose result is not used.
> 
> Discard writes to $r0 in kvm_write_reg(), and use it for all registers
> written by instruction emulation.

The fix looks good to me.

Besides MMIO writes, a stale gprs[0] can also affect CSR, CPUCFG
and IOCSR emulation. For example, "csrwr $zero, csr" could write
a stale value to the CSR instead of zero. The CPUCFG index and
IOCSR address can similarly be wrong when rj is zero. Keeping
gprs[0] zero fixes these cases as well.

Since you already have a test using the KVM API directly, would you
consider adding it to the KVM selftests as a follow-up patch?

Reviewed-by: Tao Cui <cuitao@kylinos.cn>

Thanks,
Tao
