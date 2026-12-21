Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839438;
	b=C0FUIzKGbEfusSdM/1pM0T/JOLpw71lNVGi4LRJLw1gJpIOQzYG7l0VTQ4BS3GKgaDoO
	 mfOkmvtZRwYS4wEL1vvfTf+yS6d5R72lH276wSSSE05z0lwBSE1oMGGCefR6UT4P/y8hk
	 xwCZPPuu8tvJy/gfyp3p6820WozpZCIQMbTLW9EcYzxmt96sTQ26SqXhAZdbHsX4Vjnrn
	 OZ/pVvsNPlpqf94ZKW/e0yKq3oH6khTM129EqoIUPrU3txPfhUNMclaRJkrRQizkiHsph
	 SzJ6nMB3hdxLreze63kUbpO2BU8NocMBmHmA4EvZkHvA5fbB8drJ9EBs+nCrjYmAAvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839438;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=khCnMxJzXtiBn61SRB7mf0nCS1m83lQIANQLk8piuqg=;
	b=WTuz4g076ZAOdP3eeuzDWwUBcItgWnnXsnN50WQEU5+8RxfIwY1gVPkcUTD60pGOrzkY
	 WEpwemwWnIYLdyYoHyCDGxwUkDKq6YM4Zb4tT5Neoj/u5GaEm/PWCIC2PSEn3beF3AEWo
	 tgPFzBh4uStlheYg5J2VrTmlUGxIpJekICUCoOWasI5ulUDo8zonEVUWTqIKMaeG3C3JP
	 pwoiPn1mKxQ6WtBwuZyLjbhiBAdKa964pvs7dQqsLVcoWf1g7fGDMaO/AV07IuoWRckVP
	 iz5BShiTDjbnm4pOsU3BvDhZqhNPzvGA3FC/l0kRaY/SAvoPR27pepoxtcDRsOfBZKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CHsZ/Zby";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FB7606A334
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 07:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHsZ/Zby
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EBDB1F000D9;
	Mon, 21 Dec 2026 07:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839438;
	bh=khCnMxJzXtiBn61SRB7mf0nCS1m83lQIANQLk8piuqg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CHsZ/ZbyQ4idUDOEW7ybXltMfvobA7zHCiexeOXlzbDzCnZplscFkYQHjYnVvNsMC
	 q6NdLkxkHMRkQtJf3+Kc+6v6e/GssCZngeovNCFPCFl1LG/IrnpUdViI2FoUAFQA3B
	 RBgkYEUVP4MVqyNser3LmROhozgQWEN2LS+CdfVfn06+ogbkXacHJMFiSYys/Wls4+
	 KduNjsFjnxrZ1jUTiAPBLamX/w4y0x4zToToOnFEqZ4Vy0o0Fhe0843E//ruLzPVWI
	 SAsqDG4k3uFpLHgarZTAP0/utdeLG3jg2xJ/A0iFRpSR6fvLKTXCmrCJaUtoA5Wx4d
	 QuQg0yqfn42Rg==
Message-ID: <sashiko-outbox-281130@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 02/10] RISC-V: Add PVM UAPI definitions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruoqing He" <ruoqing.he@lingcage.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221073645.3768556-3-ruoqing.he@lingcage.com>
References: <20261221073645.3768556-1-ruoqing.he@lingcage.com>
 <20261221073645.3768556-3-ruoqing.he@lingcage.com>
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
Date: Mon, 21 Dec 2026 07:50:37 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] riscv: pvm: raw UL/ULL suffixes in UAPI header break assembly
  inclusion
- [Medium] riscv: pvm: UAPI event ABI relies on internal non-UAPI struct
  pt_regs
- [Medium] riscv: pvm: hypercall IDs squat on 256 SBI standard extension
  IDs
--

commit 6e3d00675833221d00761c7a538cfc05a0cc5051
Author: Ruoqing He <ruoqing.he@lingcage.com>

RISC-V: Add PVM UAPI definitions

This commit adds arch/riscv/include/uapi/asm/pvm_para.h defining the
RISC-V PVM VCPU struct layout, event flags, hypercall numbers, and ABI
constants, and registers the header under KVM/riscv in MAINTAINERS.

> diff --git a/arch/riscv/include/uapi/asm/pvm_para.h b/arch/riscv/include/=
uapi/asm/pvm_para.h
> new file mode 100644
> index 0000000000000..c9d03cf63de9a
> --- /dev/null
> +++ b/arch/riscv/include/uapi/asm/pvm_para.h
> @@ -0,0 +1,87 @@
> +/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
> +#ifndef _UAPI_ASM_RISCV_PVM_PARA_H
> +#define _UAPI_ASM_RISCV_PVM_PARA_H
> +
> +#ifndef __ASSEMBLER__
> +#include <linux/types.h>
> +#endif
> +
> +#define PVM_RISCV_MAGIC                 0x50564d52ULL /* "PVMR" */
> +#define PVM_RISCV_ABI_VERSION           1
> +
> +/* Match x86 PVM hypercall number base for cross-arch tooling consistenc=
y */
> +#define PVM_HC_SPECIAL_MAX_NR           256
> +#define PVM_HC_SPECIAL_BASE             0x17088200UL
> +#define PVM_HC_SPECIAL_MAX              (PVM_HC_SPECIAL_BASE + PVM_HC_SP=
ECIAL_MAX_NR)

[Severity: Medium]
Should PVM hypercalls use a single allocated SBI extension ID instead of
reserving 256 raw ecall IDs inside the SBI standard extension range?

On RISC-V, 0x10000000..0xFFFFFFFF is reserved for standard SBI extensions,
whereas experimental (0x08000000..0x08FFFFFF) and vendor
(0x09000000..0x09FFFFFF) extensions have dedicated ranges in asm/sbi.h.

Claiming 0x17088200..0x170882ff directly in a7 bypasses
SBI_EXT_BASE_PROBE_EXT discovery and risks colliding with future standard
SBI extensions when native non-PVM kernels probe for PVM.  Using one SBI
EID in a7 with function IDs in a6 would match KVM/riscv.

[ ... ]

> +/* PVCS event_flags bits (aligned with x86 PVM ABI) */
> +#define PVM_EVENT_FLAGS_IP_BIT          8
> +#define PVM_EVENT_FLAGS_IP              (1UL << PVM_EVENT_FLAGS_IP_BIT)
> +#define PVM_EVENT_FLAGS_IF_BIT          9
> +#define PVM_EVENT_FLAGS_IF              (1UL << PVM_EVENT_FLAGS_IF_BIT)
> +
> +/* PVCS event_vector high bits (aligned with x86 PVM ABI) */
> +#define PVM_PVCS_EVENT_VECTOR_STD_BIT   8
> +#define PVM_PVCS_EVENT_VECTOR_STD       (1UL << PVM_PVCS_EVENT_VECTOR_ST=
D_BIT)
> +
> +#define PVM_LOAD_PGTBL_FLAGS_TLB        (1UL << 0)

[Severity: High]
Will the raw UL and ULL suffixes on PVM_RISCV_MAGIC, PVM_HC_SPECIAL_BASE,
and these bitmasks break assembly files that include this header?

This header guards <linux/types.h> and struct pvm_riscv_vcpu_struct with
#ifndef __ASSEMBLER__ so .S files can include it, but neither GNU as nor
Clang's integrated assembler accepts C UL/ULL suffixes in assembly
expressions, so expanding any PVM_HC_* macro in assembly fails to build.

Also, the 1UL bitmasks target __u64 PVCS fields, which narrows them to
32 bits on RV32 and clears bits 63:32 on bitwise negation.  Including
<linux/const.h> and using _ULL(), _UL(), _BITULL(), and _BITUL() fixes
both issues.

[ ... ]

> +#ifndef __ASSEMBLER__
> +/*
> + * PVM VCPU Struct (PVCS) for RISC-V.
> + * Mapped read/write in the PVM supervisor shadow page table, and unmapp=
ed
> + * in the PVM user shadow page table.
> + *
> + * User-return fields (sepc..s11) are modified by the hypervisor when
> + * delivering an event from PVM user mode, and by the guest before
> + * PVM_HC_ERETU. Supervisor-mode events use a pt_regs frame on the
> + * interrupted supervisor stack and leave the user-return state intact.
> + */
> +struct pvm_riscv_vcpu_struct {
> +	__u64 event_flags;   /* IF (bit 9), IP (bit 8) */
> +	__u64 scause;        /* virtual scause of delivered event */
> +	__u64 stval;         /* virtual stval (faulting addr / insn) */
> +	__u64 event_vector;  /* PVM_PVCS_EVENT_VECTOR_* | cause */
> +	__u64 event_origin;  /* PVM_EVENT_ORIGIN_* */

[Severity: Medium]
Can the UAPI event ABI rely on kernel-internal struct pt_regs for the
supervisor event stack frame?

struct pt_regs in arch/riscv/include/asm/ptrace.h is intentionally
decoupled from UAPI past struct user_regs_struct, and its trailing fields
(status, badaddr, cause, orig_a0) use unsigned long and are not
ABI-stable.

Any future change to struct pt_regs will silently corrupt the guest stack
and supervisor state restoration across host and guest kernel versions,
and external consumers have no UAPI definition of the event frame.
Defining a fixed-width __u64 UAPI event frame struct would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221073645.3768=
556-1-ruoqing.he@lingcage.com?part=3D2
