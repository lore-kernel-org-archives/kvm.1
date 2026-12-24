Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091510;
	b=NnTckQFMV6qiNWaBcVmkE0d32FkG12seo9kT+kRpKPWmtHILvy7g+ahfufdiPNM2BoBc
	 T5ma6wiDOn5Sgi58TidPT/08RNokylFzK4AiEZORYOI139iigtjwBnQ+L5aO9O8+dnjXR
	 W36SoLNlBHyuHpByKOBDEStBA4JMCxJMsxdTn+B+zW7+Aqm4iOiO7f0wC9nEbMxmADoXv
	 TAvhM8HfHlU/u5UDO2YCOKBdl/SU14YHX5cpNTlbdtp8+3B/P/Tp5oS/aj7EEC00pPLmd
	 RDtFiXhx+f2ybnKj0KyqG2xKgoaekNs/8w/N3T1+Srs+mkpi81j3MQevhcgg0sVZRYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lTLN3jBGfBQXNA+Mk8BzDtQyoYsm/sRFA1cJw2eBKfU=;
	b=2GPwZv4Kt2MM4ge0A9OGOUrUOLCPA2UK24finXsz5X+gmd99sSuds3O7lTVY/z7YQL2y
	 ADNrtYClqmDfevZWWQaUnWN2/X/xfDSj/JtVuJ7ahtUYpEC1eWrjLKiLnZtYtM+jw4T53
	 sMgiZS0YHh0o5IYYOMRgpWLfC1k6KTc/atvU8jahyxs5S8B09qq7D7jRlNuupOBXLTjK9
	 d4YpgaZnajzdXe1Av02TSlM+RCkghd7/NcesvDyzwjTp77Fnd4H6Q+ZD00kCKDkSFHV4I
	 cjTU9CHBUFGqeHYX8TkQKvILuEno+s60zk/WVOIoX4JggSj7FzmSdouy6oYs5Svg2ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IqDL45FI;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF86606A31A
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 05:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCF86606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IqDL45FI
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38adbe81e8dso3226951eec.1
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 21:51:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798091509; x=1798696309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lTLN3jBGfBQXNA+Mk8BzDtQyoYsm/sRFA1cJw2eBKfU=;
        b=IqDL45FINDau+WFBmScc+riOxYn+hBQl/E4TW71blRepDRUH+/oFReWeLT5giqnXrR
         YJwHH63ADHnvnpQjExOv2gnc2jhSuFGHreSCApMR+3eyxbRuVUyjGHSw3VUH320k8G53
         W2pfAgV3YUR6YMbX2uI4+xQB0EP810JIuS7i64T4PV243MPVtfsK717VXwo6T2U30hf5
         HqN5bK7rI7GfzF+DUhYBaF3MLTnpujZ5gcadkjnERY7inLUWAI9K48u9iGPqvr9m8bzi
         iyYQUYxYMlot4vJh7FSo9HwmC4PpfEuqJCGNUFWhKx4H3Y7GLvyBAyxtFvVlI4AlQ12V
         CQdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091509; x=1798696309;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lTLN3jBGfBQXNA+Mk8BzDtQyoYsm/sRFA1cJw2eBKfU=;
        b=agUvBhzE99nJqbN2/7AM05pDAPEd9Om4BOsVJulK3iGU9knVYkpb3NA4Tuv3t8rGHh
         Vtc++FF9fU2SAMESeZJVWOpVMwuwfTL//F9TzlHRrNZojmiNl9rxnwcuIdwnMImMRhMn
         gtXhSgGFBlVY9dixDKNI7xxC1XLyw0gm/TuIDMG7tfdPnrbVQLZmrUW9UFIUEryFR9hb
         slawB+6uHxyx+QuiZbu064UiGL4EF4KK1O53c/jiY65p1q6cT8w9EIBlW4z/JWfXmrEA
         cPv2U9McabKg82jDGYbCjB5qRZkFqkOQZ4jKCXjwxGcHaTj6Vub4tFYo8A/ul3/Zji1f
         f6tw==
X-Forwarded-Encrypted: i=1; AL+hErE17CCJdwc7fC2wmoadywrDz1yiKp6rzcCkTCzaOYbmEpyMiGsYFcGXXaCRq4xN8vhb2O0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2Zs3LRNdJLpeMfIVHeRHqi0L/y9BirRJjpEXVP6/CeVU1/7c7
	At8BevP7kAP8w7McPgpN+fAFmxDBOdhR4x4hZ12mqFU/Wd9bX4v9cPDF
X-Gm-Gg: AZFdTZe3hLZzSieTQBU1smASvC9AexY/DPncfgkqin0ZmRwWVJlfdLnwnGkOmu8/aPC
	Y3nR1HIpRAfXNwMwUdG6AxSphxeM17Rb569J/4AazQ2d2Lk3J6rsxYXSXD3US5z/569GFRG7JmZ
	CDDJScD/Hvq8b03JZ7MafqP5ZaE+sJhIHq+5grisynPXJv1zxDJz42UnQzuwLT6XeyXb3edpfQg
	omBRNVqcIgwlnhov4QZAzmBruRGTImqwWMIc7hVOVBwN28j4WZABx2xcVNl74FKQWbXUSoL39vG
	Svj+QHst+w7/cFfcvSYLxk9nkzJ8hJfkmyCd+bbZp0HuU4cZ2ZRC2ZP+UhEONZMPF7HMvV8ST+b
	h2qv5Mjq3I/hEtiksffRlU+rzW2fNsrQIQPsoJQRDGccPuJdaxuZ05o7XjRTc7BUI/8iypOh5pz
	je2B90TowMW4RXHsGSpCB95RKAMF1tdijHGQJOcgNFb5CPuLcidG8WDv04v1mWs83GUDvMb5ASV
	UXtYZuGrPidjV82J33oQjRqMtBtlXG3CQqGwlOW7bZZHLGC2uNmO4V4yOTa6YKVUn4fSM81eIfX
	kr+p/wSAvZhfc6ZX26XqyLCNt2wrvXEXUOdKcZ1Z5vAi4+OqY42OPL/H4H3rax8XPToro2izFej
	ppo/lMvwzWr0yXACw0FW8arRwduk=
X-Received: by 2002:a05:7300:80d6:b0:389:cbf4:eb31 with SMTP id 5a478bee46e88-38b18345007mr10178458eec.8.1798091508809;
        Wed, 23 Dec 2026 21:51:48 -0800 (PST)
Received: from li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com.com ([49.207.201.152])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm279565eec.27.2026.12.23.21.51.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:51:48 -0800 (PST)
From: "Mukesh Kumar Chaurasiya (IBM)" <mkchauras@gmail.com>
To: maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	mkchauras@gmail.com,
	msuchanek@suse.de,
	yeoreum.yun@arm.com,
	bwiedemann@suse.de,
	renzo@cs.unibo.it,
	mchauras@linux.ibm.com,
	agordeev@linux.ibm.com,
	sayalip@linux.ibm.com,
	frederic@kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org
Subject: [PATCH V5 0/2] powerpc: Support for generic TIF bits
Date: Thu, 24 Dec 2026 11:21:36 +0530
Message-ID: <20261224055138.2742845-1-mkchauras@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series switches powerpc over to the generic thread_info flag layout
(HAVE_GENERIC_TIF_BITS).  powerpc already uses GENERIC_ENTRY, so the
generic entry code already handles the arch-independent TIF flags; the
only blocker was powerpc's private bit numbering, which conflicted with
include/asm-generic/thread_info_tif.h.

Patch 1 prepares the decrementer code for deferred hrtimer rearming
(CONFIG_HRTIMER_REARM_DEFERRED), which patch 2 enables.  SPRN_DEC is
level-triggered while negative on Book3S and MPC8xx, and timer_interrupt()
does not always write it (e.g. when should_hard_irq_enable() is false).
Previously hrtimer_interrupt() reprogrammed the decrementer before
returning; with deferred rearming it only sets TIF_HRTIMER_REARM.
SPRN_DEC can then stay negative until interrupts are re-enabled on the
exit path, causing a spurious nested decrementer exception, extra
cpu_base->lock acquisitions and, with CONFIG_PREEMPTION, preemption ahead
of rseq_grant_slice_extension().  The patch writes a positive value to the
decrementer in timer_interrupt() before running the clockevent handler,
skips the handler if a rearm is already pending, and calls
hrtimer_rearm_deferred() from KVM BookE, which runs timer_interrupt() with
MSR[EE] clear and so never reaches the generic irq exit rearm.

Patch 2 selects HAVE_GENERIC_TIF_BITS, includes the generic header from
asm/thread_info.h and renumbers the powerpc-private TIF bits to start at
bit 16, the range reserved for architecture use.  This unlocks:

  - CONFIG_HRTIMER_REARM_DEFERRED, which defers re-arming of the hrtimer
    interrupt to the interrupt return path via TIF_HRTIMER_REARM,
  - CONFIG_RSEQ_SLICE_EXTENSION and a dedicated TIF_RSEQ bit,
  - TIF_USER_RETURN_NOTIFY.

Tested on powerpc (POWER11 pSeries CONFIG_RSEQ=y +
CONFIG_RSEQ_SLICE_EXTENSION=y + CONFIG_HRTIMER_REARM_DEFERRED=y):

  * tools/testing/selftests/rseq/ -- all tests pass (basic_test,
    param_test, basic_percpu_ops_test, syscall_errors_test,
    slice_test via run_timeslice_test.sh)
  * tools/testing/selftests/timers/hrtimer-rearm.sh -- deferred=1
    events observed; no new dmesg warnings
  * Boot and basic workload testing shows no regression

Changelog:
V4 -> V5:
 - Swapped the patch order so the decrementer fix comes first and the
   series stays bisectable; HAVE_GENERIC_TIF_BITS is selected last
 - Call hrtimer_rearm_deferred() from KVM BookE after timer_interrupt()
 - Skip the clockevent handler in timer_interrupt() when a deferred
   rearm is already pending
V4: https://lore.kernel.org/all/20261223120708.1426612-1-mkchauras@gmail.com/

V3 -> V4:
 - Added patch 2 to keep SPRN_DEC positive across deferred hrtimer rearm
 - Used generic TIF_POLLING_NRFLAG
V3: https://lore.kernel.org/all/20261221125502.609880-1-mkchauras@gmail.com/

V2 -> V3:
 - Rebased to latest powerpc/next-test
V2: https://lore.kernel.org/all/20261027074710.129819-1-mkchauras@gmail.com/

V1 -> V2:
 - Commit message updated
V1: https://lore.kernel.org/all/20261021144453.232372-2-mkchauras@gmail.com/

Mukesh Kumar Chaurasiya (IBM) (2):
  powerpc/time: Keep decrementer positive across deferred hrtimer rearm
  powerpc: Support for generic TIF bits

 arch/powerpc/Kconfig                   |  1 +
 arch/powerpc/include/asm/thread_info.h | 36 +++++---------
 arch/powerpc/kernel/time.c             | 65 ++++++++++++++++++++------
 arch/powerpc/kvm/booke.c               |  8 ++++
 4 files changed, 71 insertions(+), 39 deletions(-)

-- 
2.56.1

