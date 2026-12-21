Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839268;
	b=Psom5N1n8Lqk/C828TK4RbY6CeM35j7FwI+5uYLCe3+0GrXUYpo+FBGZXtQMBtd5HbLL
	 bPZE/qDcbjzQD1yXDi9A6Inn8ATYiBGQkgWNat3Ss0WC5ZcWV5IWfJTKHj7LUJMB8VUB/
	 JXvxO5+vHJ18FezkNKW5UZusv/1kVqI2PoiKwABBLxUCKre9ZXbd3513YHc8zp7JVHDL0
	 MTravAp0J2i0vBigZnU2ddDrPrpudTn2QSW9BISCO2emF+KCwxc95AJipt1voosR588xS
	 5hcSrPVa45VXHzca5xlL3w1/z0smmkbZGkuAPv8hqaQeGBklXwgfP4ueNnIaYB1pdYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839268;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gigClQh/bQMWF+Re4wZ4sca6ekzZ5y9/a2sKwu8cic0=;
	b=Alltrg8WJLY0xAfkhyU8w9QYQBQH6t3C1K0goDPJZLqVukecxo+6GOqYMFaUv9syKz84
	 +Adt9c0gYesMIGv14Myb+9Tv60GKda3kpkQbnSS5h2M3seqlSo49Vb7JRHPhlH0mLCWS/
	 Vz1bCQKrpLeRySgGSaP5kRnT8CmNgKtCElY16oH9BZnfIDk4/INuT1Iz8JBttxjTU6e97
	 evyhWtszSljK+BD+O/aBTvLvcQ8Vz+valHxzOrCDGcRMhWDIt9n+moKETLS1sGGPNbg50
	 w/FnPmCy8sl92zxTsBs0RGfIjeLgT2X+IKw2OrDwJW5IHpiT9k/OU9rajsRB3quSH2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pxny9rkA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B73D5606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 07:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pxny9rkA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 488141F000D9;
	Mon, 21 Dec 2026 07:47:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839268;
	bh=gigClQh/bQMWF+Re4wZ4sca6ekzZ5y9/a2sKwu8cic0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pxny9rkArqoKcYa5YZ9JpLFzm4FaFEl7Axer9Mqgg+qeG0Q6dLT71EqA2zyMlCNtn
	 bYioRIxlQN0Zw7xpE2ivLcePzx/fE4eM+nIdRoMXOBTVdXki0yXktIYk9uGIj8a4+g
	 CTnQ57425Th71rba5GZPtCqPxd1oFRlGiTeP48u/xWcAN0bIg5hANL8HtLsvc0uylL
	 KreGy/eHXtf+gLVZri4hoSkKYwglAtPpBjlPpIx5T64Y5mvNOxvBUXxvchCwXSE4pO
	 g5tNIqjfWKd/sog9wFLg0Er+uOyNsIQAs6vcTuY2i+yjdJa11nCQy4MKhU9njX7D9Z
	 5H/cb3NSlnL3Q==
Message-ID: <sashiko-outbox-281123@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 03/10] Documentation: KVM: Add RISC-V PVM
 specification
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruoqing He" <ruoqing.he@lingcage.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221073645.3768556-4-ruoqing.he@lingcage.com>
References: <20261221073645.3768556-1-ruoqing.he@lingcage.com>
 <20261221073645.3768556-4-ruoqing.he@lingcage.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 07:47:47 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] docs: kvm/riscv: contradiction on SBI HSM exits and user ecall
  scope
- [Low] docs: kvm/riscv: supervisor event delivery conflates exceptions
  with IRQs
- [Low] docs: kvm/riscv: invalid reStructuredText inline literal on
  ecalls
- [Low] docs: kvm/riscv: privileged instruction emulation omits
  supervisor-only scope
--

commit 3176a54e5540d607b57dd47a6ba550e3edda2513
Author: Ruoqing He <ruoqing.he@lingcage.com>

Documentation: KVM: Add RISC-V PVM specification

This commit adds Documentation/virt/kvm/riscv/pvm-spec.rst describing the
RISC-V PVM design, Sv39 shadow paging layout, PVCS, hypercalls, and
AIA/SBI mediation, and wires it into the KVM documentation index and
MAINTAINERS.

> diff --git a/Documentation/virt/kvm/riscv/pvm-spec.rst b/Documentation/vi=
rt/kvm/riscv/pvm-spec.rst
> new file mode 100644
> index 0000000000000..70b6baefdb859
> --- /dev/null
> +++ b/Documentation/virt/kvm/riscv/pvm-spec.rst

[ ... ]

> +- Privileged S-mode instructions executed in U-mode (S-CSR accesses,
> +  ``sret``, ``sfence.vma``, ``wfi``) raise an illegal instruction except=
ion
> +  (``scause =3D 2``) and are emulated by the host.

[Severity: Low]
Should this restrict host emulation of privileged S-mode instructions to
guest supervisor mode?

Both guest supervisor and guest user code run in hardware U-mode, but
pvm_emulate_priv_insn() only emulates sret, wfi, sfence.vma, and S-mode
CSRs in guest supervisor mode and injects scause =3D 2 for guest user
mode.

The S-mode AIA CSR emulation description under "Interrupt controller and
SBI mediation" omits this guest supervisor-only restriction as well.

[ ... ]

> +Guest ``ecall``s outside the PVM hypercall range are SBI calls and are
> +virtualized by the host (BASE, TIME, IPI, RFENCE, HSM, SRST). HSM and SR=
ST
> +operate on virtual harts and exit to the VMM without affecting physical
> +harts or resetting the host.

[Severity: Low]
The trailing s immediately after the ecall inline literal is invalid
reStructuredText and triggers a Sphinx build warning with raw backticks
in the output.  Using an escaped space before s or writing "ecall
instructions" fixes the markup.

[Severity: Low]
Does this paragraph contradict the "Event delivery" and "Interrupt
controller and SBI mediation" sections below?

Only guest supervisor ecalls are handled as SBI calls (user ecalls go to
syscall_entry), and pvm_handle_sbi() handles HSM in the host kernel
rather than exiting to the VMM.  Only SRST and legacy shutdown exit to
the VMM with KVM_EXIT_SYSTEM_EVENT.

[ ... ]

> +2. From guest supervisor mode (when ``IF =3D=3D 1``): the host writes a
> +   ``struct pt_regs`` frame onto the interrupted supervisor stack, clears
> +   ``IF``, and enters ``event_entry + PVM_EVENT_ENTRY_SUP_OFFSET`` (512)
> +   while staying on ``sup_root``. When ``IF =3D=3D 0``, the host sets ``=
IP``.

[Severity: Low]
Should this distinguish synchronous supervisor exceptions from
asynchronous interrupts?

IF and IP only gate asynchronous interrupts in pvm_maybe_inject_irq().
Synchronous supervisor exceptions (such as illegal instructions or
unresolvable page faults) are delivered immediately via
pvm_pvcs_deliver_event() regardless of IF without setting IP.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221073645.3768=
556-1-ruoqing.he@lingcage.com?part=3D3
