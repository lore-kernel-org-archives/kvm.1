Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797567469;
	b=dhXaSoX2otxVHKibnGfyKk0mU1cB2nNs80jRsrMLVqkmE6UKZZ/GT5rfPwBiJF72tzyL
	 HO3SdgqXnH3msUgPfyKKv6OoolCIuCNuoVAxvzqwcTBb1LOVAMuLHPXB9BRaWZr7fA4SU
	 ds6iDuU98c1BcMqTVLafdSmPdFfAkx2yHIrUOQpCVSi4jFNBUlBrlvFot15c/xE+2wpIB
	 kWX0sp2m099AMc/EVkMuDLy9+/MueMX8+uqjQXF4Ob6D/WcIz/rDUn8JRiK6w1P+CWltb
	 JGub5sp8rze6XZgYJiAziPFP4TQFmx0jaCNUbGMEsSPqrfdnvtBMvl8EW915SiL2NMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=piz7hRyKGxe8IWBOwK81ymlkEmQv+FnIO4YGQfXk3kI=;
	b=Xoe6BByTvlWymY/s+/oeKvcthxluenMZnHtCziwIe+rMjFhQ/1R/e1lOALWQjll2+K2k
	 VcFDMDbepEheiL9dEWY4cCnJqY1rdqbJz8z7B4VsqkSVd3/QLS9uJS/3ZNZzImwSzAvfv
	 5s3dkNPf3qlLNOMzWrUeKycY0WI0upnCL5sNX5ulMcrmlghUAatIloIB0scnN/8FbFfLR
	 zNiJWV6gppZdkXQqO3q6SEVJn3TsOymeftfhU1SoWCJxGkfEkKCzW47yFa25/f2cBtMX8
	 oCPWnJVr6JyW++r4omcptW/ibsqfETXiyQhPptuO8q+rvS2ZXuCeZe/oNRtfrOU/nvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=RGDBsuCt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D30A1606A33B
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 04:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D30A1606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=RGDBsuCt
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4e8cea62795so88793f8f.0
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 20:17:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797567467; cv=none;
        d=google.com; s=arc-20260327;
        b=MxkcsxJA49R1t7qsnc0XfNvjoDDzY/SHaHNNBDpYLcf9Xf0s5+x3HylKKMoze2HbcF
         jwx8pltrvuuCYHp/WMClVw9myokzdXWRRUO7juA1Tc5YWdkuuaOys1BXp8kkf+vMB2ui
         9aED8TS6o2cq5Ubzi91jmzgeiSNXoo+yi3NzNIlz1Ni7xoYeNTKdLe8oGIsAQMjhjQ/9
         IqZnUslgGoa4pNxkDWAY4S7PpIh16PFsVs7BOE1oUs6W5Y028Z62p3zE1fKL+S+i70tp
         JRJQYfCFGFaWYEAx5mZcIw7FAvhShQUx7vnfEdvejRyjTDz2/Nawn/ApKHrwsYg028XC
         4a9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=piz7hRyKGxe8IWBOwK81ymlkEmQv+FnIO4YGQfXk3kI=;
        fh=M4+Whd747cEHEmK66g0gjMJ0HZgDr4sfjCvZTh/1mw0=;
        b=jUAGXJOrlQiAb3K/djSp9n+cKV9paXk0hUlMVucVNDkt7mW1CmL9QQZBM5OXpnAhqH
         IanwAg4AGCaSnk0GWP18Rm5LxjAmFtxQILhE9A39sWBYCns7uo8XfAasepQz0CrrgclP
         x/O1T+R28sJPGBTlKYxY4h6v60l9jbjiWRH9HIKA+D2Y1bCY7y+OX7h4eo7ODfiI2iXa
         R2p6ZtTyTEE+UR40vfuSSt+GOshaOSY5e9pnJIX7dkgonmjeSTRoTCGZm835Ga4iT1+d
         +L4IVH6O9Q7ifrvgAHS6xyeLvoKsMMtZ9K7nuqYgj+WwocsRmW7B030RdaEE51QHIVQz
         YrTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797567467; x=1798172267; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=piz7hRyKGxe8IWBOwK81ymlkEmQv+FnIO4YGQfXk3kI=;
        b=RGDBsuCt3RjVV/MDYQaxr5FnYSBESE/ja53cRG/L+0RGMjjupoA5o18zxoe9/EwHdi
         u0bjO8VM/d/kp37a8/VtSFn3Bmb5XWxd/hdwweJURndltZFa8OKnTK7ZPrDXj/9EAaco
         aZGDV280OAfHDPztWfht7uOqF5URDsHL5ff2N14DId9mAE8jY6tOJ7OH+dpO2gMq+Qdo
         sYaKWYLiSz3XcgUuDNrVDQb1woeldcbKpWyWgF8RxqlbRdb83/+leRLBthcfMHNSqEYU
         35OvybH/eiex9XbPAnALo49/GuleOUwHJ0xOoUZl6kyOreVnwt/GopPvcL/yDvZaRNaG
         2GtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567467; x=1798172267;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=piz7hRyKGxe8IWBOwK81ymlkEmQv+FnIO4YGQfXk3kI=;
        b=u3XMNTB/F836D1YcWWI+cACzXbyo/O64KwGlUX0s6N963gsbwNnbua30mb6oUK633P
         vx2DFbB+E6p5tw21bFQX6n+dME1iGE0fjLRqFE2Jxjb2wmF3TL+w+XRjsWEO11PyhSWo
         AGXYhq4vWBEkMvybV3c6x7DDqey01l/4n2vwCSeOzSe9Jz6Cm5P1fNsBElLNL7Xu470V
         5Nm6TKNHvXKNrAHcpgs+aZT9e443nuchC1qCZrW27r0v4bK6z275idD+VtuHTkVRlG3l
         gYNAClQiSRL8FWkIb4dftb9FFaxVkAP04JnUyCNli8cwbnfOtRtjH9+zFsq7AUosZnAi
         UBkg==
X-Forwarded-Encrypted: i=1; AL+hErFUclO+tlHvnmOFNsva/o+3kMhISIKVCycFRZ/pAMazeu3zzS3myl6kAIO43Teqa7X/zxA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPu+w1BQWbTjvUEIuA9apZgK/KwS/evYcJWpkPo1DGz5MoB1w3
	tCsnXrBbZNa6OGfGXIC9cPgxDkZRNStJdudhKGcFOj3EYnVVFtLJJu8yXghy/aDDMhQWBsBhgJl
	VQtofV6vbGLkhq6ZtP7/0IpLJgaUvj5hYZTYpvmuTWAHefmgVnw5ry6iTYQ==
X-Gm-Gg: AZFdTZc1kkKFukfVu6jh7kFaeQ2ckI7P4sLONsUmVupb8cGFuWk+R0N2Mv+/YS/6dwt
	xLrZ3IZIEz28ZSkSvG6c8HmKbP/4gqNbgvekBUU2Ok+ZdJHVtJ0DLW6HgJsnXEKg+NICTe5f4J+
	h9cn9yTEM3T2hHORTyseWt9uZtFU9H2lA0xNf0OopwW8g4ToHydNaybqbryVNkTJBzqBalH8yX0
	DfqwHcH2g3ftCTifauzHZ+Ox3k8ovA/EyUJXtnDrprKyflcwavJPbOB23dCKN7CYnpJ4zoBGaaz
	bJIRiq3YMAC7psHYHwAvxIob8PDuaoIskJ/4yo7tmEjPbOnbE7noahqjpKucYnN7RjuSdwwwzsy
	RnHAlr0kNhNZVHT0ieRjUkEP1LBAwd5n6XdbGftQVx2SB47YWXG/N4MhS6fISXHBCMOMZvJF0kL
	xRKk8DwS/qTnqpwg8YMU+RfnxUka4Vjt8XbXbMm7ejRpAmFNgNcrsMnz5duGugZnn8LpJDhX9Db
	hb0
X-Received: by 2002:a5d:658b:0:b0:49b:f7e8:6f3d with SMTP id
 ffacd0b85a97d-4eb8483b2cfmr7826720f8f.18.1797567467132; Thu, 17 Dec 2026
 20:17:47 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAAhSdy2LKvkjQ1ZjpsYQvNLbFZriboQfG5VwbOLGJZLBQ0eMyQ@mail.gmail.com>
In-Reply-To: <CAAhSdy2LKvkjQ1ZjpsYQvNLbFZriboQfG5VwbOLGJZLBQ0eMyQ@mail.gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 18 Dec 2026 09:47:36 +0530
X-Gm-Features: Aa3M54rOeLJc0I_MXO1aRNAuLdXrI86LSGfwUrxxqDtI7Iiw37fh2YmKSwl7_wk
Message-ID: <CAAhSdy3YBmenf7tOkibo_JgUu2vaiZHz7Aaxx7h1AOj9ppYyrA@mail.gmail.com>
Subject: Re: [GIT PULL] KVM/riscv changes for 7.5
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Atish Patra <atish.patra@linux.dev>, 
	"KVM RISC-V (KVM/riscv)" <kvm-riscv@lists.infradead.org>, KVM General <kvm@vger.kernel.org>, 
	linux-riscv <linux-riscv@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paolo,

On Thu, Dec 17, 2026 at 6:34=E2=80=AFPM Anup Patel <anup@brainfault.org> wr=
ote:
>
> Hi Paolo,
>
> This time we have quite a few G-stage and TLB related
> fixes and improvements.
>
> Following is the full list of KVM RISC-V changes for 7.5:
> 1) Age G-stage PTEs locklessly
> 2) XArray based hart-to-vCPU mapping for faster MSI injection
> 3) Redirect misaligned MMIO fault to guest
> 4) Convert IMSIC vsfile_lock to a raw spinlock for RT
> 5) Lessen steal time update overhead
> 6) Only fast-path dirty-log write faults on host-writable leaf PTEs
> 7) Run vCPU timer callbacks in hardirq context on RT
> 8) Account G-stage page table memory
> 9) Sanitize TLB on both previous and next host CPU
> 10) Introduce gstage TLB flush and yield callbacks
>
> Please pull.
>
> Regards,
> Anup
>
> The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce3=
64:
>
>   Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)
>
> are available in the Git repository at:
>
>   https://github.com/kvm-riscv/linux.git tags/kvm-riscv-7.5-1
>
> for you to fetch changes up to 113be58dcf981c1f50232eb808b242d2bd96bc50:
>
>   RISC-V: KVM: Use cond_resched_rwlock_write() in
> kvm_riscv_gstage_unmap_all() (2026-12-17 15:39:33 +0530)
>
> ----------------------------------------------------------------
> KVM/riscv changes for 7.5
>
> - Age G-stage PTEs locklessly
> - XArray based hart-to-vCPU mapping for faster MSI injection
> - Redirect misaligned MMIO fault to guest
> - Convert IMSIC vsfile_lock to a raw spinlock for RT
> - Lessen steal time update overhead
> - Only fast-path dirty-log write faults on host-writable leaf PTEs
> - Run vCPU timer callbacks in hardirq context on RT
> - Account G-stage page table memory
> - Sanitize TLB on both previous and next host CPU
> - Introduce gstage TLB flush and yield callbacks
>
> ----------------------------------------------------------------
> Anup Patel (4):
>       RISC-V: KVM: Convert IMSIC vsfile_lock to a raw spinlock
>       RISC-V: KVM: Sanitize TLB on both previous and next host CPU
>       RISC-V: KVM: Introduce gstage TLB flush and yield callbacks
>       RISC-V: KVM: Use cond_resched_rwlock_write() in
> kvm_riscv_gstage_unmap_all()
>
> BillXiang (1):
>       riscv: KVM: Add hart-to-vCPU mapping for faster MSI injection
>
> Koichiro Den (4):
>       RISC-V: KVM: Order writes to the SBI STA shared structure
>       RISC-V: KVM: Batch user accesses when updating steal time
>       RISC-V: KVM: Skip steal-time updates when run_delay is unchanged
>       RISC-V: KVM: Run vCPU timer callbacks in hardirq context on RT
>
> SeungJu Cheon (6):
>       KVM: riscv: Age all G-stage PTEs in a GFN range
>       KVM: riscv: Read G-stage PTEs once when walking page tables
>       KVM: riscv: Write-protect G-stage PTEs atomically
>       KVM: riscv: Free G-stage page tables after an RCU grace period
>       KVM: riscv: Age G-stage PTEs locklessly
>       KVM: riscv: Only fast-path dirty-log write faults on host-writable =
leaves
>
> Tan Chi (1):
>       RISC-V: KVM: Account G-stage page table memory
>
> Yicong Yang (1):
>       RISC-V: KVM: Redirect misaligned MMIO fault to guest
>
>  Documentation/admin-guide/cgroup-v2.rst |   4 +-
>  Documentation/filesystems/proc.rst      |   2 +-
>  arch/riscv/include/asm/kvm_aia.h        |   4 +
>  arch/riscv/include/asm/kvm_gstage.h     |  17 +++-
>  arch/riscv/include/asm/kvm_host.h       |   4 +
>  arch/riscv/include/asm/kvm_vcpu_insn.h  |   4 +-
>  arch/riscv/kvm/Kconfig                  |   1 +
>  arch/riscv/kvm/aia_device.c             |  54 ++++++-----
>  arch/riscv/kvm/aia_imsic.c              |  82 ++++++++--------
>  arch/riscv/kvm/gstage.c                 | 159 ++++++++++++++++++++++++--=
------
>  arch/riscv/kvm/mmu.c                    | 121 ++++++++++++------------
>  arch/riscv/kvm/tlb.c                    |  29 +++++-
>  arch/riscv/kvm/vcpu.c                   |   2 +
>  arch/riscv/kvm/vcpu_exit.c              |   4 +-
>  arch/riscv/kvm/vcpu_insn.c              |  38 ++++++--
>  arch/riscv/kvm/vcpu_sbi_sta.c           |  68 ++++++++------
>  arch/riscv/kvm/vcpu_timer.c             |   8 +-
>  arch/riscv/kvm/vm.c                     |   3 +
>  18 files changed, 397 insertions(+), 207 deletions(-)

I had rebased of riscv_kvm_next upon 7.6-rc6 to avoid conflict
with some other patch which was merged in 7.6-rc6.

A small change was missed in the above rebase attempt which is
resulting in compile-time warning of unused variable. This can be
easily fixed as follows:

diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
index 6b7fd567d804..c2a151974166 100644
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@ -207,7 +207,6 @@ void kvm_arch_flush_shadow_memslot(struct kvm *kvm,
  gpa_t gpa =3D slot->base_gfn << PAGE_SHIFT;
  phys_addr_t size =3D slot->npages << PAGE_SHIFT;
  struct kvm_gstage gstage;
- bool flush;

  kvm_riscv_gstage_init(&gstage, kvm);
  gstage.flush_tlbs_range =3D kvm_flush_remote_tlbs_range;


Please let me know if you want me to send v2 PR.

Regards,
Anup
