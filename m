Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839150;
	b=YkX/9aQpsFqFysdM/e9kGJJAyi/STJ7vrh8PWI4FSxtFXx4fUj7VpuaOCO9L8SsLlkPS
	 3P1i79iClXIggv358fVtlb9sY9WPjrG+QtE2XLt+5Y/1Jh8Qs3k+aCtOg4qYs8uCFNmqp
	 TSSp7utvh5CmNm9Y86gk0x6uZm3yvKAPXCPoxsubQfJmZ/JW1vsTBMx09D4lWPpx3recl
	 KCO1nBX6A4WX0G9h2ilpj8U75bv3uZKfe/lfBh4RczS7ct4WL3BvWPfENBodmTafzgMRB
	 XP3VlItmb56qbyfu+Mb+8TNk/RaagkKbG40eUwBFAjeHdXrZAMlpmGU+b9gy4CqDYQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839150;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=liC5SyhT5LixhRwi8Ko0VmwGD855+E9NWEMFjWBfOYU=;
	b=WP2BS6qygAv/FnK5ZxgrsbeXJZELvNW/FFO7FVaDbye4QxpBvV8awoIK/5TnpNE6/Mwt
	 KDtJvZacmUrxZXFuKoKh2bsMoDrnbnltFxzPltnsWCWcZCdeXGch44aEU2U5MR7WicwgO
	 SONq00SrtEvLtV9UEm3W50HMxorrrTD5h3H6lNnr0GIcop1/UYKOePkARS/YjsIOUZNOT
	 sfpYwWNJn7BmjSbLwC0arZSfhHA8+byIakxjpxvYowf9hoNQEnaM/XqpR/M6rrUwIiyEa
	 S3GHvenwLNr8m61cGo0aXdvfBfoBOXY1khWHcYpn24bytGD+ih0tW3qhF3szYa3s/5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4En6Yvs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB1B7606A334
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 07:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4En6Yvs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A2081F000DE;
	Mon, 21 Dec 2026 07:45:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839150;
	bh=liC5SyhT5LixhRwi8Ko0VmwGD855+E9NWEMFjWBfOYU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m4En6Yvs+3q70LDs0QfPi296peowINrZBPe72LcPvXPbK99uHCiMqQQLt8SjIIBOx
	 QxNG0rM68eKKZMQIk6GfusAg17/My4AMuR+6SpqK+gI1Pj/eirFOOlzj9WvPQ0z4SD
	 cBc+iWdmKepylIQQKO9voXGLY2BAJ4PYvZh6t1aE/CT/BHb4WQUcoDs8K194agESq7
	 PyLcVwjsg82AxNu7MajM/d40LfcZYWJ/b0TMpqI5Uk3wJQlvXoLofO7JBqh3+Tw+8j
	 /6TxKmyil2UuHF2C5qd6f9m69ItDCAliQAjWVSQyIOXHHOfrxKYnm2UiS6WrEEuZWe
	 EhSU+XIxydcLw==
Message-ID: <sashiko-outbox-281121@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 02/10] RISC-V: Add PVM UAPI definitions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruoqing He" <ruoqing.he@lingcage.com>
Cc: kvm@vger.kernel.org
In-Reply-To: <20261221073308.3706469-3-ruoqing.he@lingcage.com>
References: <20261221073308.3706469-1-ruoqing.he@lingcage.com>
 <20261221073308.3706469-3-ruoqing.he@lingcage.com>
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
Date: Mon, 21 Dec 2026 07:45:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] riscv: raw UL/ULL suffixes in uapi/asm/pvm_para.h break
  assembly inclusion
--

commit 03f67cedee6cc59cc2603333656e0ec8bbc2dd84
Author: Ruoqing He <ruoqing.he@lingcage.com>

RISC-V: Add PVM UAPI definitions

This commit adds arch/riscv/include/uapi/asm/pvm_para.h defining the RISC-V
PVM VCPU struct layout, event flags, event origins, hypercall numbers,
boot-detection magic, and ABI version, and adds the header to MAINTAINERS.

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
> +
> +#define PVM_HC_LOAD_PGTBL               (PVM_HC_SPECIAL_BASE + 0)
> +#define PVM_HC_IRQ_WIN                  (PVM_HC_SPECIAL_BASE + 1)
> +#define PVM_HC_TLB_FLUSH                (PVM_HC_SPECIAL_BASE + 3)
> +#define PVM_HC_TLB_INVLPG               (PVM_HC_SPECIAL_BASE + 5)
> +
> +/* RISC-V PVM specific hypercalls */
> +#define PVM_HC_SET_PVCS                 (PVM_HC_SPECIAL_BASE + 16)
> +#define PVM_HC_SET_EVENT_ENTRY          (PVM_HC_SPECIAL_BASE + 17)
> +#define PVM_HC_SET_SYSCALL_ENTRY        (PVM_HC_SPECIAL_BASE + 18)
> +#define PVM_HC_ERETU                    (PVM_HC_SPECIAL_BASE + 19)
> +#define PVM_HC_SRET                     (PVM_HC_SPECIAL_BASE + 21)
> +#define PVM_HC_FEATURES                 (PVM_HC_SPECIAL_BASE + 127)
> +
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

[Severity: Medium]
Will the raw UL and ULL suffixes in these macros break assembly files that
include this header?

The header guards linux/types.h and struct pvm_riscv_vcpu_struct with
#ifndef __ASSEMBLER__, exposing PVM_RISCV_MAGIC, PVM_HC_SPECIAL_BASE (and
the PVM_HC_* macros derived from it), and the 1UL flag definitions to
assembly.

Both GNU as and Clang's integrated assembler reject C integer suffixes in
numeric literals, so CONFIG_PVM_GUEST builds fail to assemble when
arch/riscv/kernel/entry_pvm.S expands PVM_HC_TLB_FLUSH, PVM_HC_ERETU, and
PVM_HC_SRET in li instructions.

Including linux/const.h and using _ULL(), _UL(), and _BITUL() (as in
uapi/asm/hwprobe.h and uapi/asm/ptrace.h) would strip the suffixes when
assembling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221073308.3706=
469-1-ruoqing.he@lingcage.com?part=3D2
