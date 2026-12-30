Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622038;
	b=4yZKGWnUAcYv+DtJI9X4ODPpabulXy1InPtARi/PAphnJ7KSz3NmFwBqP/TEEyA+DQP8
	 G2rHc/e4CwbHeEYwjKrZ69gmWvbhkHeVmu/M2YmNaU+nnTYLhx0ORoGexo2ieENLm9pAk
	 V81CMWiMmQxbRk7x46YM0s2TqhVMAbnY+b60yun2uwQRll13nPAYU9xIo6BJ40ZuTPi+0
	 sHwSlD6+yP2GBBC1dKkw83OXuWOOME8iGDSNmVkWnDuc4B2cHWQAPce7gmV6TptXXLpPd
	 eV333E+5VVtbaPHEYG2LzIrUodNpvDHtZNV1fVsKAezbDKrHkabXNO2OfCnMMW4K6Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GAKD/7vPn70n84CVgCJd8SKbzcB2MVTc2baWDoseZLM=;
	b=Uxq0uFvOyulczrOFG2GN9+L/2RHcJVl3zAJ+FWC0GzN6fLxF7XnuKE5teIKi24wS9Pfg
	 nIuI7tng+Kve9E5ajtKrIKmaCWqPWmsRMxHLL0udkBXRrLZbY1otJd+FMhkyESXbj02HF
	 bFLlLwbgqmUS8TvVIEVHN4UqIKPzms4u0Fsw3Sfy0wVII7EX7o1Q3Hp+fLHN8i4sshPSi
	 nxVOB+DrDJlZgBwC754mBlzyel+gDeow3ELUaA7H1nNf+Tpx0zJ1JpuQ7DIbVZv+7L+05
	 OmLnVh2TgC7I9NfusXYTG9DV+40SCU60lAjy5Fv/bujafW0LZQSyqUSTbGDAUbk5h6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iaFi0Z80;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AECCF606A687
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 09:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AECCF606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iaFi0Z80
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so63378425e9.2
        for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 01:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622036; x=1799226836; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GAKD/7vPn70n84CVgCJd8SKbzcB2MVTc2baWDoseZLM=;
        b=iaFi0Z80y0bLPk9OFwMgIKS+2Xg/Kcg/p8yL6auBUgaMdmJCAlEXoA3ujTppBeBwOb
         HZYBaEu40m8VhIpBux6QmSLEV3QPqLrKmWTxXKheeOz7X7BhWxJtki0hgHzzSH9AAmIF
         FS82hLLKb2rAsCxTAY6LtMEn+rQkpQ0bjBRWrllPMEyQBm6v62wtaITb0nMui7CiVub+
         D71lo+xk/CbrZcHJ1VRYegm0R29zql6MH2kCypcMbGYToueWAYHJJpRi4CEqfwbMg/hy
         9Nixk9d2oh5UaH/9d8H9GBgI6HeJeMV28Q29a4q4Bdg7JqJn+OyPr2JFuLWuvY3QcyzX
         m11w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622036; x=1799226836;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GAKD/7vPn70n84CVgCJd8SKbzcB2MVTc2baWDoseZLM=;
        b=qix3Ev3fevh3jhaacJXsnLIbmuiAalNZ51uXtiEBCEUmL/9p4hUh9wRMI0JhCYS9OW
         P1ZK0jyrmtSjJ88LcgpBGq5RD27aZKcAQhnZ+BdkPzOOQbPa5vUsgKW51XrETgqEEdEs
         ydlooPdJJB0Q6CtySF3pxngoi8XQGrk1D0LEK8612TvOnSVhg9l7mvBguh+NcPUp/3tQ
         HqCyW8gIgEJ6tIRn8PNrVNrJHdl5QBxQofSsO0SgHyKpCf3Ok7UhH0rZ+doQjJs8Qb9p
         cwX4djgzgXsP6hwSxHL5EDEoAgUQJZu3sPA3bQJGfoyg6vmfpuReXS41Z/wz98Tfl8wt
         nyvA==
X-Forwarded-Encrypted: i=1; AL+hErEmBNZmlogrkq+xMWsIJf93RmGpHnhhrZUo08eRFlbjbAynAAWgcfIYEzEh5TYqqXKWVi8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3XDF9O4wV0kJOTzmvDeagdsPi46yInb4gTZ3doRLEfOtfOzhJ
	2Kj9RFszzVsOc6Mv1WO6aqtwfF0k7IZORj5jB2gFXDVlf3Q6X/YZ+U/w
X-Gm-Gg: AZFdTZcwgyKwu1Y4D/cl7z5+BfIWo44EcXw+IHkX9on76ozsPztc8ozTG0yNq8xgbsz
	WVGThPXwTEER+M3b4mTuTPFsToLviA1Gh/XDpVHW3BrL1opaDrAuRRt8Y7QfgVGCZtZh1QlWIhT
	J7woWvfzbOZrfKbQKj/eolS2AlnjR0GDkb8uWxLpb0MMRtbgvM/J3BbWQ8v52P94ZXqjsrpotIv
	ekOWh+dnpjsO6hOBEFWDoUy1HuAjLkwLeepaQAqp4DppiKvoh4LCHZhErlrDL6k+v1/gZPq93/+
	OBZnJ6QNax0NtDazca5IqVUW9m8EB6tl8ykcYPnal3tImOrgDPMVHbL571xqwmOWcMBC3FYw0Th
	O3qfRbbmXqrzIQ1AIfi0wdbv1tntP5KGngNr6XwGnywIhMWf6tnX44VucRURieuDtN3x/JPprXw
	saMgMDlcjafv3BU43wcGD/fOYWHVbrOrNln7gOkufKomtVOJZrOYRNF0cin7VaSvjDQDM2cZxzj
	kLvV7zeTiKsmeF/jfhF8S8/nW38UAdyUWBngQLbhmaE9E9ztHdOeG1m6eeUYRk6CqhCKBlMq0bS
	xpJr97in8CsF8mT0FnVhOYosrxebJxFSW9gpbrQT2LXatf4ooF0SQdqfEJcmRfp74glwkpjLkfZ
	e7MucWFUWSiqdKw==
X-Received: by 2002:a05:600c:3509:b0:4bf:3937:a99 with SMTP id 5b1f17b1804b1-4bf39370d84mr121370125e9.11.1798622035897;
        Wed, 30 Dec 2026 01:13:55 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.39.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm346351305e9.0.2026.12.30.01.13.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:13:55 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	D Scott Phillips <scott@os.amperecomputing.com>,
	Zaid Alali <zaidal@os.amperecomputing.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sean Christopherson <seanjc@google.com>,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v3 0/4] KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
Date: Wed, 30 Dec 2026 14:13:43 +0500
Message-ID: <20261230091347.346701-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

AmpereOne AC04 and AC04_1 r0p0 are affected by erratum AC04_CPU_14:
when a timer compare value is at least 2^63 counts away from the
counter, the timer condition can be inverted. An enabled virtual timer
with CVAL set to all ones can therefore assert ISTATUS and deliver an
interrupt that does not clear, which can leave the guest stalled. Such
a CVAL is a valid deadline that any guest may program, and the
architecture requires that the timer does not fire before it.

KVM already emulates the timers for a broken CNTVOFF_EL2 and for a
missing CNTPOFF_EL2: the registers trap, the vCPU holds the guest's
CVAL, and the hardware gets a value derived from it. Patch 2 forces
that emulation on the affected CPUs, with a zero offset too and for any
host mode, and adds the only new logic: a limit on the distance between
the CVAL given to the hardware and the counter, in timer_apply_offset().
As for the broken CNTVOFF_EL2, a guest hypervisor leaves the erratum to
L0.

Patch 1 is a separate fix: kvm_counter_compute_delta() can return 0,
which means expired, for a timer that is far from its deadline, and the
workaround relies on it for every trapped CTL read. Patch 3 lets the
host emulate the virtual timer registers of protected guests, as it
does for the physical timer. Patch 4 adds a selftest for deadlines 2^63
counts ahead.

Testing
=======

The problem was first seen on AmpereOne with QNX as an L1 guest
hypervisor and as an L2 guest: both stalled on a timer interrupt that
never cleared. Both stalls reproduce without this series and are
resolved with it.

Under QEMU TCG, with a test-only CPU property that makes the generic
timers compare signed, as the erratum does, and the AmpereOne MIDR (TCG
checks the behaviour, not the timing or the performance):

 - Without the series, the existing arch_timer_edge_cases test fails in
   VHE and protected nVHE mode, and the plain and protected WFI tests
   reproduce the all-ones deadline failure.
 - With the series, arch_timer, arch_timer_edge_cases (including the new
   far-deadline check) and the WFI tests pass in VHE, nested (VHE+NV2),
   nVHE, protected nVHE and protected hVHE. hello_el2 passes in nested
   mode, and both protected modes pass the protected WFI test.
 - With correct timers, the same tests pass in VHE and protected nVHE,
   with the AmpereOne MIDR (workaround active) and with a stock CPU
   (workaround inactive).

The QEMU change and the protected-guest WFI test are available on
request.

The series applies on top of 87b69755cfd3.

Changes since v2:

 - Reuse the broken CNTVOFF_EL2 and missing CNTPOFF_EL2 emulation as it
   is, forced on the affected CPUs and also with a zero offset, instead
   of a separate code path. This is one patch, and has no host mode
   restriction (nVHE is covered too). The counter is trapped with an
   offset only, as before.
 - Drop the handling of missing FEAT_ECV: these CPUs always have it.
 - Do not apply the workaround in a guest hypervisor: only match CPUs
   that implement both FEAT_VHE and FEAT_E2H0, so that L0 alone handles
   the erratum.
 - pKVM: do not emulate the registers in EL2, let the host do it as for
   the physical timer. With the erratum, EL2 no longer writes its own
   copy of the vtimer state back to the hardware.
 - Drop the KUnit test and use counter values valid for any counter
   width in the selftest.
 - Replace the patch that made the cycles to ns conversion overflow safe
   with a smaller one: do not return 0 when the conversion wraps for a
   far away deadline.

Changes since v1:

 - Add a Fixes tag to the cycle-to-nanosecond conversion fix.
 - Remove the AArch32 virtual timer register additions and correct the
   hardware CVAL translation when the CNTVOFF workaround is active.
 - Handle the virtual timer accesses of protected guests in EL2 rather
   than forwarding them to the host, in a separate patch.
 - Require KUNIT=y and make the KUnit tests table-driven boundary
   checks.
 - Replace the far-deadline and nested selftests with one short check
   in arch_timer_edge_cases that does not wait.
 - Update the testing results.

v2: https://lore.kernel.org/kvmarm/cover.1798440271.git.haseeb.ashraf@siemens.com/
v1: https://lore.kernel.org/kvmarm/cover.1796901286.git.haseeb.ashraf@siemens.com/

Haseeb Ashraf (4):
  KVM: arm64: timer: Don't report an unexpired timer as expired
  KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
  KVM: arm64: pkvm: Let the host emulate the vtimer registers
  KVM: selftests: arm64: Test timer deadlines 2^63 counts ahead

 Documentation/arch/arm64/silicon-errata.rst   |  2 +
 arch/arm64/Kconfig                            | 20 +++++++
 arch/arm64/kernel/cpu_errata.c                | 34 +++++++++++
 arch/arm64/kvm/arch_timer.c                   | 51 +++++++++++++---
 arch/arm64/kvm/hyp/nvhe/hyp-main.c            |  9 +++
 arch/arm64/kvm/hyp/nvhe/sys_regs.c            |  3 +
 arch/arm64/kvm/hyp/nvhe/timer-sr.c            |  7 ++-
 arch/arm64/kvm/hyp/vhe/switch.c               |  8 ++-
 arch/arm64/tools/cpucaps                      |  1 +
 include/kvm/arm_arch_timer.h                  | 58 ++++++++++++++++++-
 .../kvm/arm64/arch_timer_edge_cases.c         | 58 +++++++++++++++++++
 11 files changed, 235 insertions(+), 16 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.43.0

