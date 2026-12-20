Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797747145;
	b=NDXVUazoGqHCkDOXMtnoHx18JHdIDkHHY8zw3qO2zDNWAmff0PVbIZDUbo6dFdxeyuMJ
	 96Y/HZiXqxOe4MMeQ0HSedGHqm7e5Lmnebh4EdXARsYWTO/wfdktNhnT5qrOQ/VZtutcU
	 43eATKT1r0jiFpNt5A/kdUNDB81O3flQRlutukSlsBNywvu2ecRrMNfgX/iZv2TOw/Isf
	 jwuvt6u1KXWWvqFLojtMWWqfS7umu25NdywNLVufOegGw8uzUzyLASfgBCBe0AyA1yEQy
	 RzWbL//CggkG1MsE4E8LR/PWR/H8XXvrczYsLZueWcTWmhMCdlN8JSuKo+cwbHugqUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797747145;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=6htWhxGy0BxAL/vjUnKuFFbmALSWkKbZiQveZ1rnl6k=;
	b=uqrMP02Y42Ae/E7YELDqBshvy6RBz04NZLCyOsd8pRldUQUXXiTE99SkxLwZOwDwS6Fg
	 sruu9TK1YaF3TRyB2rwaSDhDIuotJNQXWMb7+YXgok2cVASFfAHVzUaIJOJnrEMzm13Y3
	 uhn5l+ePM/ZDTtFXxaonv1LiLt6hM9wfYzSJqYwk0mjGIEwEHhLfCi8VmsFaY83HFS0EU
	 c6U1pBx35i5K0+R6SC/iVeBLBvfDQuVmVp/WRelNuqW+vXh84/9nAY/iZpWhGfEPoF9q2
	 s8j3fgpuPm8LNdGwfc7iM7/xcWV7b9Jvblf03t2v072GSpJIL1ENSlX50utbzI0iS/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JnFKujD5;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF68606A689
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 06:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BF68606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JnFKujD5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=6h
	tWhxGy0BxAL/vjUnKuFFbmALSWkKbZiQveZ1rnl6k=; b=JnFKujD5Oc1aueMhjY
	qTGfv9OYKMdTmlt/uPXFTELXO1AN9K2Ixjt+Udlm3Hxh1en9B4ANr7b3v+ZRF76S
	tyMDvoSxwEVA2gIeEFKPBII88jsWxCU26gXOH+VwDnwBPax1wnp/6LZuq2T9sP+a
	UDM6SbZs5h4+a6FD2Pd/V450A=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3n6M8cSdrD6UEQA--.61898S2;
	Sun, 20 Dec 2026 14:10:05 +0800 (CST)
From: Jinyu Tang <tjytimi@163.com>
To: Tan Chi <tanchi25@mails.ucas.ac.cn>
Cc: anup@brainfault.org,
	atish.patra@linux.dev,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	andrew.jones@linux.dev,
	radim.krcmar@oss.qualcomm.com,
	nutty.liu@hotmail.com,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	Jinyu Tang <tjytimi@163.com>
Subject: Re: [PATCH v2] RISC-V: KVM: Fix CSR restore after vCPU migration
Date: Sun, 20 Dec 2026 14:09:58 +0800
Message-ID: <20261220060958.19290-1-tjytimi@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208052752.615644-1-tanchi25@mails.ucas.ac.cn>
References: <20261208052752.615644-1-tanchi25@mails.ucas.ac.cn>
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
X-CM-TRANSID:_____wD3n6M8cSdrD6UEQA--.61898S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJrykKw1DAw18JF4xKryDWrg_yoW8GF4xpa
	yfZFs09F4kX3yfZFs7u3W7XF1agr4fXF43Jry8tF18XFs8CryvkFs5KF1UZFyfJwsYyFWF
	vFyqg34SgayDXaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUWv38UUUUU=
X-CM-SenderInfo: xwm13xlpl6il2tof0z/xtbC8h0QiGsncT1fXwAA33

On Tue, Dec 08, 2026 at 01:27:52PM +0800, Tan Chi wrote:
> The CSR restore fast path uses last_exit_cpu, which tracks the
> last guest exit rather than the last CSR restore.
>
> Consider the following sequence:
>
> 1. A VCPU exits the guest on CPU0.
> 2. Userspace modifies a CSR via KVM_SET_ONE_REG.
> 3. The VCPU is loaded on CPU1, restoring CSRs and clearing
>    csr_dirty, but returns before guest entry due to a pending signal.
> 4. The VCPU is reloaded on CPU0 with no other VCPU loaded on CPU0
>    in between.
>
> Since last_exit_cpu still points to CPU0 and csr_dirty is clear,
> CSR restoration is incorrectly skipped. The stale CSR values
> are then saved back to the VCPU context, losing the userspace
> update.
>
> Track the last CSR restore CPU separately using last_csr_cpu
> and invalidate it on VCPU reset. Mark CSRs dirty when initializing
> the VCPU configuration, since KVM_PRE_FAULT_MEMORY may load
> the VCPU before its first KVM_RUN.
>
> Tested on QEMU TCG with two harts. Without this fix, both the
> guest and KVM_GET_ONE_REG observe the stale VSSCRATCH value
> (0x100) instead of the value set by userspace (0x200).
> With this fix, both observe the expected value (0x200).
>
> Fixes: 1323a5cfe52c ("KVM: riscv: Skip CSR restore if VCPU is reloaded on the same core")
> Signed-off-by: Tan Chi <tanchi25@mails.ucas.ac.cn>

Reviewed-by: Jinyu Tang <tjytimi@163.com>

Thanks,
Jinyu

