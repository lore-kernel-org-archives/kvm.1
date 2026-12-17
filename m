Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797512699;
	b=eUbz5MkqBiUMRaxqnuTUNZ7WtJotQGtuMX1+qjVyLnfcF1f7PmrTJeY2CEyoq0PzSkJi
	 VA1JCwHfjoegcGVHcoCAii/d2YmYapdWD4j0E/U6Wpoh8E1UuU0CYhJAP90wzz73aSRkg
	 2cIEnEXPqWyahJoHABVrvX5x15iv48acyjsvxmDKvs0eGk1DQPxHL71L7wRwG3107QsT/
	 A1ZbStcqdFtS8rFhacRKZP/uNiatZOqLqU8p1FzmVb0mFgZCOO3fQZLZNaEdLii2aE1m6
	 BABw4Kj6T4tG312GaKANGLW7kmQ8SeCA7Gy0l/zVE5NZoLT66JMK1YWOPBBdse0agpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=AKJFwpNQq7esxXtbeFSqhHNSW/TabP2P12HZemj2ZxI=;
	b=x50bwWoePe0RNidtW/UqtmFIU5r50PCmuVqM4Jzaawdk62xwq8pk3+oRpEBont+IGBKX
	 E98ytg7WE9rmD7FKPRj+XkZt92sd9gYtynT00PhFx1lRTUCsaoSjtQEhv/oCEzRFiwoWb
	 wKklxfsN1psDJ3rt8XSL1guvv5St0c1I7/jkPqC6bEWRx5JIDt29n4DSSf/EBjuBa6FIS
	 OA+DqjxLHmqDQyek5E0c9Zx1hbGsv++KORvUoJkBVDdpHXHKAXSIwkmNIPFzR4WrI+O6U
	 Pavus0N0hAHi4RkHn7tz6FKejXSOUpfu8Pf8AshjEecmnblTXYwU/xtjBo84gFDHo4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=HZ8N5h7S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E32F4606A32E
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E32F4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=HZ8N5h7S
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so4704665e9.0
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 05:04:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797512697; cv=none;
        d=google.com; s=arc-20260327;
        b=LJPgkY2XeIEe8nNxXP5v87zELeZfHuAiDxYeN6MY+38xTNTeHrdNWETAiDabYItdhz
         EBtOu8uA5xu7JCLCIJPe2Bs5rxPnNI4oqEljGK8d0VJf1oN2Ias5G1Wcc6kW3JeOoKtl
         9mm99LB87IHP9+w/WXhW0jYJLfE/4l58mGumCJ51nreTTvJFBV6jecfCFPd+0bEkoo/2
         THm+DdAid2Xcqf9hXgncKHR1mftEZa6uyadbnlR7k/oziulVy1b3lmEC4801Xz6eEs0i
         Oq0K9cBVlKqMlTgnSMekBIhxi113hU07eeMuUvGhI5MDlrzlDC25liGU5fBxQDSl/Mx0
         h6jA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=AKJFwpNQq7esxXtbeFSqhHNSW/TabP2P12HZemj2ZxI=;
        fh=5n+d3n9I8seeGc46OtbyHIYD/AO4Xf1VqZTmlt2uOcM=;
        b=s1Ji5aTql58AigfO1udY9/s1Ty7Fpv9TfCDvS7Po0Dbq2aIB8hOWmwl/ErMGiyxnVo
         UWAYXFmgMq8zu8ub9Jxg8SX9yh9ngbDI9E8lzm1LKaULr0uponVN7rmLZIJic0z3TZ1c
         y+iiSZ5gTTwkmnsgF43U7kY/GakvBRlUvCUF9uKzPk0MGJYOq9rHhmuQ6eurxrogKLS6
         iTOd2LnuvofkbEA98oRI80KMjkWO0Lvfe3Fx8xoztLhNR/yjVA0uHi+9KmIAFZBz+EKh
         FaOYygtal3gMxu4IPty4ppJs6CSIQaqmGW153QObFIjdkME3L7Zqk0keV1D3E8eLH4wa
         UxVQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797512697; x=1798117497; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AKJFwpNQq7esxXtbeFSqhHNSW/TabP2P12HZemj2ZxI=;
        b=HZ8N5h7SK6baaRN12aLZA+B2wSgYmDR+ePScGUblE/p1wlSMALF5mjn/8TsI/LCeY2
         RzD9we6Q7+4h1Si2CxGWX0qz1L/E/3oeioUaUIPFTjHq/RnaTKMcDZauopg8tsacujVI
         WBVBVR0dkrqTg8An9QiqXXVq5qp7f5dVLUkj8Vpq8oP9EeC0ezVDwZohqJZ2dQUnyWUk
         4hGnNVouD37uMlGSTLleQ/Xt3gKMavRWIsSE3PQzSDyiYmV2YlAdozLm2Jvh3n9jPQJ3
         waYrdC4Aq4D83igUMq+pugxBeyoqgnNoAZOeeYQmE0VRwfaXS3sDDbDCbBUhATzwoYg6
         vN1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512697; x=1798117497;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AKJFwpNQq7esxXtbeFSqhHNSW/TabP2P12HZemj2ZxI=;
        b=0PzUUtLGk/TA4BAbcpBKBqp6mR9uawIumSCqp73aG0RIqp2i89dBTQlAa0c/oprogV
         61T2Uu2SjnEbdAN3tLI0h3aFUz4vL72MwWurMHdnsaLfRMHhyUQHPlisSivgq3xWmZQ0
         C+xYXy/6Ro8Vevl3XRMFIJs9p3fxqS6Dk5JJnyuCS2ccbu8hvm+LmNc9poJQm2i6KHXe
         OaMYL11iuxW+PEtCt1DX4MEHPaeuV+iHzvb6J8NOI0YdMqNhDt4iYXHZ8nNh/qNK6aeP
         TRMbaX5TSFhto+A5osPXYo7bZdh5oBId9iW8z0YowYggba+XB0H6cLrdkqGmH5FPxFz1
         85AQ==
X-Forwarded-Encrypted: i=1; AL+hErHXy1YWh5i5hu0lwDVauSBBpI+uuqvsDrtWZcvW8ocHmtQeC9Fam1czmI7OWlFIubFM960=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDCfk+cI/5bcV0lbf7ptNKCajGluud+93ZlPtGRN/Nya/sKgiz
	6gUHPTFkl7exy7YjDn2kUhdqkFxFagERn98VEEjytjCRcS31A7gyHMI2qqDg2wkFCllTa5NyITy
	+gvDQZFWOBLly9hhJQKV4a9aeuX+QnxZSvzzvkxybNg==
X-Gm-Gg: AZFdTZeryTcCfQBv5Lwh4ZW9uRUVsxQ8C1yzCRq2PC1JkxrBmPw0axsyyPk3C/t/GhZ
	bmogUebR5jEQoWXGeJeErRvnHmSqJ5qAXEdTK23L0ApvNxQY9g/is9gqpVVDhS2SnHEyOUyUZUF
	waggFtK9WyVh6sFOps5Q5+rbCDspY9s3R3EEkoImXCb5ryEdnY8RemEsgykM9ZejDhppw3Tqp2+
	X78S2ZIoJ/iktF758vdPLJxWHhNWL3ATfRGTNU/fV+nMdP3dNBb9UQSPBz4gouWdBCGUnMJ3LR8
	FOup9iIMH9A5wj2c5Hqk2+9+qhOxo+ArXIEnT9Oar33KmPAA4aKIdC7Zoaz4C328N7vutjtzT+c
	/AmbpspHMspeZ40v6V3br6oUuDpGhPuWrA+A2QeHeDc02J+txoxOQ2zYRop7Pc0r/+/zTemwHY2
	ekiBCr2TLsP7ocuNfMpKZhinLOThAmxaJooV8DV5I8MQthFuqf4RSz4l9xQDvKIFZOWBfZsWBfc
	yrf
X-Received: by 2002:a05:600d:10:b0:4bc:9068:fc5b with SMTP id
 5b1f17b1804b1-4bd9e0cc90cmr27788935e9.17.1797512696831; Thu, 17 Dec 2026
 05:04:56 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Anup Patel <anup@brainfault.org>
Date: Thu, 17 Dec 2026 18:34:45 +0530
X-Gm-Features: Aa3M54pjQmo1fzEXqJAi1oaAbDw7AezyUnPlr9dPXrWvebXgob99EOJEYrTp9eE
Message-ID: <CAAhSdy2LKvkjQ1ZjpsYQvNLbFZriboQfG5VwbOLGJZLBQ0eMyQ@mail.gmail.com>
Subject: [GIT PULL] KVM/riscv changes for 7.5
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Atish Patra <atish.patra@linux.dev>, 
	"KVM RISC-V (KVM/riscv)" <kvm-riscv@lists.infradead.org>, KVM General <kvm@vger.kernel.org>, 
	linux-riscv <linux-riscv@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"

Hi Paolo,

This time we have quite a few G-stage and TLB related
fixes and improvements.

Following is the full list of KVM RISC-V changes for 7.5:
1) Age G-stage PTEs locklessly
2) XArray based hart-to-vCPU mapping for faster MSI injection
3) Redirect misaligned MMIO fault to guest
4) Convert IMSIC vsfile_lock to a raw spinlock for RT
5) Lessen steal time update overhead
6) Only fast-path dirty-log write faults on host-writable leaf PTEs
7) Run vCPU timer callbacks in hardirq context on RT
8) Account G-stage page table memory
9) Sanitize TLB on both previous and next host CPU
10) Introduce gstage TLB flush and yield callbacks

Please pull.

Regards,
Anup

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  https://github.com/kvm-riscv/linux.git tags/kvm-riscv-7.5-1

for you to fetch changes up to 113be58dcf981c1f50232eb808b242d2bd96bc50:

  RISC-V: KVM: Use cond_resched_rwlock_write() in
kvm_riscv_gstage_unmap_all() (2026-12-17 15:39:33 +0530)

----------------------------------------------------------------
KVM/riscv changes for 7.5

- Age G-stage PTEs locklessly
- XArray based hart-to-vCPU mapping for faster MSI injection
- Redirect misaligned MMIO fault to guest
- Convert IMSIC vsfile_lock to a raw spinlock for RT
- Lessen steal time update overhead
- Only fast-path dirty-log write faults on host-writable leaf PTEs
- Run vCPU timer callbacks in hardirq context on RT
- Account G-stage page table memory
- Sanitize TLB on both previous and next host CPU
- Introduce gstage TLB flush and yield callbacks

----------------------------------------------------------------
Anup Patel (4):
      RISC-V: KVM: Convert IMSIC vsfile_lock to a raw spinlock
      RISC-V: KVM: Sanitize TLB on both previous and next host CPU
      RISC-V: KVM: Introduce gstage TLB flush and yield callbacks
      RISC-V: KVM: Use cond_resched_rwlock_write() in
kvm_riscv_gstage_unmap_all()

BillXiang (1):
      riscv: KVM: Add hart-to-vCPU mapping for faster MSI injection

Koichiro Den (4):
      RISC-V: KVM: Order writes to the SBI STA shared structure
      RISC-V: KVM: Batch user accesses when updating steal time
      RISC-V: KVM: Skip steal-time updates when run_delay is unchanged
      RISC-V: KVM: Run vCPU timer callbacks in hardirq context on RT

SeungJu Cheon (6):
      KVM: riscv: Age all G-stage PTEs in a GFN range
      KVM: riscv: Read G-stage PTEs once when walking page tables
      KVM: riscv: Write-protect G-stage PTEs atomically
      KVM: riscv: Free G-stage page tables after an RCU grace period
      KVM: riscv: Age G-stage PTEs locklessly
      KVM: riscv: Only fast-path dirty-log write faults on host-writable leaves

Tan Chi (1):
      RISC-V: KVM: Account G-stage page table memory

Yicong Yang (1):
      RISC-V: KVM: Redirect misaligned MMIO fault to guest

 Documentation/admin-guide/cgroup-v2.rst |   4 +-
 Documentation/filesystems/proc.rst      |   2 +-
 arch/riscv/include/asm/kvm_aia.h        |   4 +
 arch/riscv/include/asm/kvm_gstage.h     |  17 +++-
 arch/riscv/include/asm/kvm_host.h       |   4 +
 arch/riscv/include/asm/kvm_vcpu_insn.h  |   4 +-
 arch/riscv/kvm/Kconfig                  |   1 +
 arch/riscv/kvm/aia_device.c             |  54 ++++++-----
 arch/riscv/kvm/aia_imsic.c              |  82 ++++++++--------
 arch/riscv/kvm/gstage.c                 | 159 ++++++++++++++++++++++++--------
 arch/riscv/kvm/mmu.c                    | 121 ++++++++++++------------
 arch/riscv/kvm/tlb.c                    |  29 +++++-
 arch/riscv/kvm/vcpu.c                   |   2 +
 arch/riscv/kvm/vcpu_exit.c              |   4 +-
 arch/riscv/kvm/vcpu_insn.c              |  38 ++++++--
 arch/riscv/kvm/vcpu_sbi_sta.c           |  68 ++++++++------
 arch/riscv/kvm/vcpu_timer.c             |   8 +-
 arch/riscv/kvm/vm.c                     |   3 +
 18 files changed, 397 insertions(+), 207 deletions(-)
