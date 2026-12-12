Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055989;
	b=HwLwpXqAN8cTTl6iijO0K2R519hWxeZU90+aOriVop/JiW59zoiR7UiE5nolK4WYSUhC
	 9B5AKRRl0SpkKTp8A5Fsu5jeZOcDJCSAr2X299qyGzTsdW8gLMADd5Kvjww4u/qBdvzi5
	 +nT66iaPIAVavH74F5DNOmEvXSohUlEA7f0OapSkS1E6YPPUm/x3V0iB+MKl+3Q+hwlvO
	 gL6dJZeVo5YR4y/SOGBj8GV+AOqlsCsjrdh2TQYyo+Q1L05aD/6jnyHQ/ceRo7yEeinjL
	 utI4vCaeivSHSlOP5uOTLPOPU8Bla3EHhSpLjxtHxBgApJtjDN8TecQYGwijdPi5NNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F4BEeBIGNw4QJT7byH4c4QLar/neG5vrFLsjBAGFSyg=;
	b=v/AVIPYKxlZSDOhaxOZHeTDkTdQshTHcCdhNNwjUhPcz99AMoiWULr7RMc318ZMugIhQ
	 xfYmmSQgBhcMGTIlVhxVrhNzjMdlpLhNbcWQZHnM9jgqNZXKbU5sG7hu0Z7QUyOmzaoVo
	 oX42HW1ATRE1bMfUkr67zM2bfePvPnosOTCRpsULtaw4xJz2slgMyyCPx9K/e58xO7eDE
	 yR96rQlVWP5EVsK5GaK1vk4L3ivF8cPrPOIOMZr6xe4bQB4KEdUmt8vivAxIv9oRII9qW
	 yWw1XMddF4QjNnUVSp5fgNF6mNA2B+6vvaJF+ofy11SBdNkzj4+WmlWnnKTekhIzvoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JaeiaOUr;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 427BC606A31D
	for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 06:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 427BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JaeiaOUr
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38741546de9so579292eec.0
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 22:13:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797055988; x=1797660788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F4BEeBIGNw4QJT7byH4c4QLar/neG5vrFLsjBAGFSyg=;
        b=JaeiaOUr+qxZXwqiZh6ko4jf117XSvuOKpWfXUzQOlzyHhG1tuH9hMWmSNAP+cV4hZ
         Y/TmqegUmNJL1j1Mj28fDOtymyOacHRI1RrIWcZrxGFW2Cl63iYAaDQn82jecU6fs87q
         yCiAY+TQL9jEZetJowfwLMh4pbcPJlELF6lzMDrcceEv5lwU6uN0OkLpwwkuRX81h+0J
         JuJTcIIjs95p6i4WorVBQf+cH/SYip/FigYDnmPXP6eyqFV1p0Whv7I/Ogoi4pVu7y2P
         oB/eZ1xMaL9zzBKId+kN/AbyScC3XiemZ2OwRaYc/UOP4Q3TBkhnmi8bb7k5TEBioRvk
         2iRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797055988; x=1797660788;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F4BEeBIGNw4QJT7byH4c4QLar/neG5vrFLsjBAGFSyg=;
        b=JZUJlWPSQLGbGaH56HA2lCkR71OXD11L3MWaPsxGP5liOHZBlfC63oetDA7u/KPeXr
         Go3mjjcvnRjkwB+oHgOjB5fmVioZtURGrCW8iO+/QNbzqcLBI/PBlNuY+mbkGF1tO322
         zQc/0xvcIRiFYsw4h4DZEz3HD+vk8RdRJoVRrmZUPNLy6wnlDoAILx+Te8wCH+WViH4U
         ILIQByiEjeXgOV3WU87t7pYhZ1qH/5/1ligoKyoBPiD7Pd7j8JHxStIlVKyan0Mupp2s
         If1UyjVoG6zmFwc8TmdIconnkZJgheIYYwPdtu87duYXzGB2UimLjsLtU07/8QSU9W5I
         fHWQ==
X-Forwarded-Encrypted: i=1; AL+hErFZLN6CFX+/EjqNFz9HX1+OXScj5XgI1RJTUu1ES8uJ4OpOULnHXVSpVXYcv9zddEekOgc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8eDOwLKgzTA6b11wlCnCd6d/pDBbRWPFhACGUb5GRAP6eYGFyv
	PA1v2MjXjMnEySNW/tSn1QcyKuj1impneyLd+AmsLLhOELckr+MPTV5/
X-Gm-Gg: AZFdTZfz2ejKYsTPnblslr7Vx3UAzOpTMGW34KgMQJKqOSF0nvFJ4yn2lBtIIe2L9OU
	CC0XrsEu09RtkOqAjKf4Kxiz0pWkiEPlmvJnt1heIl6lYOdU4Kc8qWvo3AZnE3OTRNUWrv0Askl
	UUb3RqfG9TqXeBKDRJ71vsqWePM1ee1kRMLrTE/395fDzTos4mPuEAbiQKFMwuG7JJl837Bikrn
	yDEbw5N6IPNrSDHVeiaokMkWlsVJz+tdisP7Ausve8WKnPJU2e0wkvUaqsWiANDsdU90DF1chl3
	5R4ViimEDat6YACnYtPxY5DxB0gB7KfVm4sVLJojp1VOkhjrQPsfWUd80BMi5kSO1TSHmuUOyMZ
	YQObddErIstuOvU32X3Mbvwx+r7zD8Ey/DWvcpuv5wYKglddbvnu5TMMUgJma8iJtW8ZDxDVNWT
	HykLhlZCsXqscAZz+40NeToNt2I+N0Krbz9ZW2d0JbPoRnHg/uZvFRUvXWOCr7yZtwHIcKEZRfN
	WUGvt+tk77EJDHP6s+teSkm3eYKAXdpHKh+36tZFuz3g5E7RPJj++NwcGPtvss8Ao7EqLlfgG3V
	Q7KWQ4Y2QHjA8Cz2arcMJaqmrYBE1tYwuj4SjBTIvxDSFcgXV0pJaHpn+t4OyfoFDY671fRtzxP
	Jqe3vXuc=
X-Received: by 2002:a05:701b:424c:20b0:1b2:4f97:27d7 with SMTP id a92af1059eb24-1b62538f03fmr26403c88.36.1797055988116;
        Fri, 11 Dec 2026 22:13:08 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm2853207c88.15.2026.12.11.22.13.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:13:07 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/4] KVM: nVMX: Add missing guest-state checks on nested VM-Enter
Date: Sat, 12 Dec 2026 06:12:59 +0000
Message-ID: <20261212061303.3478504-1-youzih27@gmail.com>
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

Three guest-state checks from SDM Vol. 3C (rev. 093) 29.3.1 are missing
from nested_vmx_check_guest_state().

Patch 1 adds the canonical check of IA32_S_CET. As Chao suggested, v3
does it in kvm_is_valid_u_s_cet(), so KVM_SET_MSRS now also rejects a
non-canonical IA32_U_CET or IA32_S_CET, which the SDM (Vol. 4, Table
2-2) says these MSRs cannot hold. For the nested check, the hardware
still checks the value on VM-Enter of vmcs02, since KVM loads it
unchanged, so this only moves the failure to the consistency checks.
Patch 2 adds msrs_test cases for it.

Patches 3 and 4 add the HLT checks: SS.DPL must be 0, and only some
events may be injected. Here the hardware cannot help, because KVM
emulates the HLT state of L2 and never loads vmcs12's activity state
into vmcs02, so L1 currently gets a successful VM-Enter where the
architecture requires a VM-Entry failure. The injected-event check is
the TODO suggested in [1]. The v3 series [2] adds other activity-state
checks to the same function, so these patches may need a trivial rebase
on top of it. A 2019 patch [3] had similar HLT checks and was not
merged.

Changes in v3:
- Rebase on kvm-x86/next (c1b9315f601c).
- Patch 1: check for a canonical value in kvm_is_valid_u_s_cet(),
  which also covers KVM_SET_MSRS, and move the helper out of line into
  msrs.c, since the check needs x86.h (Chao).
- Patch 2: new, msrs_test cases for non-canonical IA32_S_CET and
  IA32_U_CET values (Chao).
- Patch 4: fix the comment and the changelog: the saved activity state
  is derived from vcpu->arch.mp_state (Sashiko).
- Patch 3: unchanged.

All four are compile-tested only (x86_64 defconfig with KVM_INTEL and
KVM_AMD, W=1 on the changed files, no warnings, each patch built on its
own; msrs_test builds). No machine with KVM access and CET was
available, so none of them was run, and there are no kvm-unit-tests for
these cases yet.

v2: https://lore.kernel.org/all/20261207063522.3605425-1-youzih27@gmail.com/
v1: https://lore.kernel.org/all/20261203053449.25917-1-youzih27@gmail.com/

[1] https://lore.kernel.org/all/atqDVkHjdJ2iF9Uv@google.com/
[2] https://lore.kernel.org/all/20261022215146.233479-1-amirmohammad.eftekhar@cispa.de/
[3] https://lore.kernel.org/all/20190819214650.41991-3-nikita.leshchenko@oracle.com/

Zihui Guo (4):
  KVM: x86: Reject non-canonical values of IA32_U_CET and IA32_S_CET
  KVM: selftests: Test non-canonical values of IA32_S_CET and IA32_U_CET
  KVM: nVMX: Reject nested VM-Enter to HLT with a non-zero SS.DPL
  KVM: nVMX: Check the event injected into the HLT state on nested
    VM-Enter

 arch/x86/kvm/msrs.c                         | 23 ++++++++++
 arch/x86/kvm/msrs.h                         | 19 +-------
 arch/x86/kvm/vmx/nested.c                   | 49 ++++++++++++++++++---
 tools/testing/selftests/kvm/x86/msrs_test.c | 19 ++++++++
 4 files changed, 85 insertions(+), 25 deletions(-)


base-commit: c1b9315f601c33327f94f1bd104b88265432421d
-- 
2.43.0

