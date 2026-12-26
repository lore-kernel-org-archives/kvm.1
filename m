Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798303206;
	b=0fCUA1dOJc3FZsvdBeiC9Zhyc+WpmW35DZ27jsEDR2rMWh6XXRskN34jW1+uNwMFJR3k
	 lFQeZO9ueKQCAfd6pXpT3f4r8jOp76f7h4ytIHFE76mOLI+71jFe4ZM7fpixhXZ6uhIzm
	 +pqz5sD//JUVolZgjCDu6j2BmcjJnt/U5rcyHomwYGyVj6l8++AiryHu/S+y3GBq7Y1Ud
	 apVKse+zZVmWjo/0RGccPwMKjl9zLZO9i3hG/Ufs6XdNpZVW/TS/MRcC51vfNIY9eJoM7
	 MLlKsiJNMfVeHCmViKJZvTVOGISPBNM+PHFQ3xtFdymoQ/v0Bmuu/3QLyy0/t1qTtkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4ittladFDOQkX222f1sjHtJt981/5C79hXsSabZtWlg=;
	b=RgBYXgkVfMDCGbSlDXuY2Yvci8z9ysrYZ4jMWTOT7/tW58vsvkxeOnJ7+LpKBVnGw3vU
	 OlJo25mk0LDoIsNfP72NFu3sTfy8F+OROpSqYJWjb2aCsh9w4FzoKchkf6SupGlGimZ1Y
	 tXvKb3K4dq5y4MbkHN7/0S8Yo2DY/c3S4f+oMqxFsxSA4wfQuTy1z0HdzRA0Y0KM5xp0K
	 MBZ6/ilu+7omjSB9YSHIJmVovp8xWXyc+zc/PRatOMpDwykmS5kA81sqB9G1aBs1qDhHS
	 ibC1wBenwfCSgf4jjXuZvU3uyYxq/uN2bBCgYnlY2M/9f7abA1SVihbROXBjgsxOZlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ARj+VRhO;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E7C2606A31A
	for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 16:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E7C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ARj+VRhO
Received: by mail-pj2-f2.google.com with SMTP id d9443c01a7336-2f547eb30e1so15822525ad.0
        for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 08:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798303204; x=1798908004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4ittladFDOQkX222f1sjHtJt981/5C79hXsSabZtWlg=;
        b=ARj+VRhORqxnx6QVubrkeDtl37GjgRCr0G5MM8RHwJSjxfww/oH/IN4f9nINQshfBG
         QeIGUq/zZ3kxFEa/JbSUT8k95tpIcqLhNafk4K0XPYDs0dwWWBSj8UIUHxm2HS6wf/3g
         wd2+P4ooHippiE3K5pwnunJdxlE98EvMDOLxCT8thyGWZZz+4oA4XpjUakqmsXSKaklv
         F49KHCG2kQWcNgCV4wGCS0rcku0p9LIgXyOmu8brAGCWSObUMr83eGPE75ht77tlcXd5
         pni1rdWMMQfC/KfudHfkDdq32GPgYjFLlZ+5bval7FTsRbwn5TId1PQcgMqF/P+IZdZw
         uqfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798303204; x=1798908004;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4ittladFDOQkX222f1sjHtJt981/5C79hXsSabZtWlg=;
        b=Camqq3GdYuLug6MkHtGI8wa7I1bVSDc3qXnEhaTFHTsW92AS1WHutiRL7uhU8GD8Sn
         AinBvHmGitEyFDzgeGstFaszyflk6+qavRu+kEyj07XeTJEB78rK3iIVPRCsAJZAdOo7
         xPPeNAZkvnhfP6Iib299uuElLepXh7QdW74OQAL3LTvVkX4H8fcss6n12W+28UrWCPhF
         /j6yD/Q+DWiMogL5TOOWzVCmBqT9i1EDmm29dZKQjMZPynDtpeBwWpvqUZIUZ5DV1GHn
         3K9Xo6eSIwmLYYKkl3WHC9wnubTrWuZaTAeP/OooNUP/Gn4bMPL834vJiP3j3gkcce+Z
         KkMA==
X-Forwarded-Encrypted: i=1; AL+hErEvmus5hhMKHtH9wS/6ZjtfF5hkx0sv7EGhg9XECsIk5SMHiUUHDPzZYfZB3f9rPrFUt1A=@vger.kernel.org
X-Gm-Message-State: AB4q+uENgUBVv9UJwjb1lgMZd9FpSvZLk5WkMfuXWuCB2Rx68Jwuy9/y
	RtiVV+uTFBDPfR570XoxyTAuDoVbtnpBd+bvDy368S8/Wc9wFXAulM2E
X-Gm-Gg: AZFdTZd5/BxU8RrmVHJdbCByC+cRTs1Q4bKYVistU0X21wJEaAaA8dFmM2kHNveQdzi
	GI37oBeMzR6y5S2YDgARuKSqE7+Ct7IH4DIp7L7aRLRvIQv+K8SAaZ9DQdh+2hTwD7/59Z3ARDA
	RBC4K3ZDezXcHlITzd+ArU6YwzD1aTN6pLTTPB6pqjI2jm7VqWbd1+qeAlcze/8SRTRoL4glBTx
	PWNfy9ejCHwS4F7lm5IhkbSke1nPaS6tuPFwypcy2DFRuqC/J2z8YX9+hFeBQIG6IK7rX77Q2A9
	NVtrMTgqwPzjEwuXjltIKOAoYNa+8ynGNFDQwPn+VNK1WQ9uLVWD6aoDO1wtEw9tuW5xAFHwIo2
	1f3azZgMfSjsXfVQr2gNLOy6SYZugf0QlK8x3snOcc5OePbNHbJXm+7sZ25aNboDhBEd6tTArWE
	/lfYJDYyMo5ZfsQps4vBNPdv1RJ/NrmpSy/nrjXRvoRp4uPZV4lbYXa12aMfk0+nFcmEvHLK/mV
	nxD1kHHXe39Clt0g+iKh4DwwQAatvJyfbtuS65iKFcqYxb/hjOQSIpYPnhuxKZ6j0Xe1bu9l/Kt
	GTnPojwOQ1IImeiogIQrI8V867Kysss+dFgDv6cj+XeiSexAhIXy5IfPl0DWcZm3mmFY71BuMBa
	YkbEarKNirqC6bMfkVTWOeeOPAw30
X-Received: by 2002:a17:903:228e:b0:2f7:6f9a:34e9 with SMTP id d9443c01a7336-2f77210b951mr127926425ad.2.1798303204178;
        Sat, 26 Dec 2026 08:40:04 -0800 (PST)
Received: from zihui.lxd ([137.132.212.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm16719448b3a.53.2026.12.26.08.40.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:40:03 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/5] KVM: nVMX: Add missing guest-state checks on nested VM-Enter
Date: Sat, 26 Dec 2026 16:39:54 +0000
Message-ID: <20261226164000.766825-1-youzih27@gmail.com>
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

Patch 1 adds the canonical check of IA32_S_CET. It does so in
kvm_is_valid_u_s_cet(), so KVM_SET_MSRS now also rejects a
non-canonical IA32_U_CET or IA32_S_CET, which the SDM (Vol. 4, Table
2-2) says these MSRs cannot hold. For the nested check, the hardware
still checks the value on VM-Enter of vmcs02, since KVM loads it
unchanged, so this only moves the failure to the consistency checks.
Patch 2 drops the 16KB alignment check of the legacy bitmap base from
the same helper, since the CPU has no such requirement. Patch 3 adds
msrs_test cases for the non-canonical values and tests from the host
that KVM rejects reserved values.

Patches 4 and 5 add the HLT checks: SS.DPL must be 0, and only some
events may be injected. Here the hardware cannot help, because KVM
emulates the HLT state of L2 and never loads vmcs12's activity state
into vmcs02, so L1 currently gets a successful VM-Enter where the
architecture requires a VM-Entry failure. The injected-event check is
the TODO suggested in [1]. The v3 series [2] adds other activity-state
checks to the same function, so these patches may need a trivial rebase
on top of it. A 2019 patch [3] had similar HLT checks and was not
merged.

Changes in v4:
- Rebase on kvm-x86/next (692aec42b449).
- Patch 1: add Chao's Tested-by, no code change.
- Patch 2: new, drop the alignment check of the legacy bitmap base,
  which Chao tested on hardware (Chao).
- Patch 3: use a non-canonical value with bits 11:0 clear, and replace
  the CET special case in host_test_msr() by host_test_reserved_val(),
  which covers all MSRs in the table (Chao).
- Patches 4 and 5: unchanged.

Each patch builds on its own without warnings (x86_64 defconfig with
KVM_INTEL and KVM_AMD, W=1 on the changed KVM files). No machine with
KVM access and CET was available, so I ran msrs_test only on an AMD CPU
model emulated by QEMU (TCG), with the series applied. The checks in
host_test_reserved_val() pass there, including the one for TSC_AUX.
TCG does not truncate SYSENTER_{ESP,EIP} and does not raise #GP for a
non-canonical FS_BASE, so msrs_test fails there without this series,
too. For the run I removed the two SYSENTER entries and the guest's
writes of reserved values. The cases with CET enumerated and the nested
VMX checks were not run, and there are no kvm-unit-tests for the nested
checks yet.

v3: https://lore.kernel.org/all/20261212061303.3478504-1-youzih27@gmail.com/
v2: https://lore.kernel.org/all/20261207063522.3605425-1-youzih27@gmail.com/
v1: https://lore.kernel.org/all/20261203053449.25917-1-youzih27@gmail.com/

[1] https://lore.kernel.org/all/atqDVkHjdJ2iF9Uv@google.com/
[2] https://lore.kernel.org/all/20261022215146.233479-1-amirmohammad.eftekhar@cispa.de/
[3] https://lore.kernel.org/all/20190819214650.41991-3-nikita.leshchenko@oracle.com/

Zihui Guo (5):
  KVM: x86: Reject non-canonical values of IA32_U_CET and IA32_S_CET
  KVM: x86: Don't require a 16KB-aligned legacy bitmap base in {U,S}_CET
  KVM: selftests: Test reserved and non-canonical MSR values from the
    host
  KVM: nVMX: Reject nested VM-Enter to HLT with a non-zero SS.DPL
  KVM: nVMX: Check the event injected into the HLT state on nested
    VM-Enter

 arch/x86/kvm/msrs.c                         | 21 +++++++++
 arch/x86/kvm/msrs.h                         | 20 +--------
 arch/x86/kvm/vmx/nested.c                   | 49 ++++++++++++++++++---
 tools/testing/selftests/kvm/x86/msrs_test.c | 46 +++++++++++++++++++
 4 files changed, 110 insertions(+), 26 deletions(-)


base-commit: 692aec42b44998269c8c70b6160b127308bc9114
-- 
2.43.0

