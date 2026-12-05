Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431150;
	b=Odhc1AZX5O9S729Jf5FvdzCik/pIkf+6kryLwCaUy5ASUNv7JYsBeA4YeEAjfxgkrg6B
	 r/ifWlv/eSYVn0GlmgZgMuYhVu8wUDexMuuUnESeXWly7fC1AOKPIQN/rkwIiSzMNgCxy
	 lodgIDv+J2yoo+kieo86VPbdGPDueOn+GH9BcDjuiFYuMwyvX66JfTRKHGZYikMvjyq+V
	 4pnGoUat8UOZe0jqB52tQQ4mo2VRHjRuvQat/ql8uvJG4nmqf1pTzKSiPr2HTjoRQkMrw
	 VpwlHko6pYraklAa+Q6G6SNOd2z6XWi16FnX9e+jjTx0oSobhU7JUheLWcAuiT6KYAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=N/unNSISdyDIyooNd37G+7ugv5llakMG2Iq3tOCY+8s=;
	b=3LXlXqjd5JDNrQqeeqnXVeeOlY74m3yhNV2buygdw2YUNhav0KjbfA4vRzJeqPBMZHze
	 C95jA6vGqicHYEZRSfGeYLXeRVavtXxt/RLnEv+BaLI73zSV4grUvhRB0JobFHy1/Bjwe
	 ynJCOI6dDpchIuoDizrBHDCYS8Hj3IWvtq1RApSVV6G/9xjdhKpP2T27z08J9tymaC18v
	 wNFgTAaBrQ3XrIZ89EpA6qm7Bh1N7JDLfHEpkuFLSHBBTD5f3t5vDmKWESwcTdcmHP5HM
	 f1UCOmlsAoWnPp93uXxqYUZ4JbPWGrag+BA49gmgtjX6Q9gkmTl6ZYe6M4faXlPrHsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l7Cbpw01;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A939606A322
	for <kvm@vger.kernel.org>; Sat,  5 Dec 2026 00:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A939606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l7Cbpw01
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f04053e460so13942655ad.2
        for <kvm@vger.kernel.org>; Fri, 04 Dec 2026 16:39:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796431149; x=1797035949; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N/unNSISdyDIyooNd37G+7ugv5llakMG2Iq3tOCY+8s=;
        b=l7Cbpw01YgIANcA6oOWY/EZ9uTEPwY2tWzRg4fxMP2AP4x9Bs+TvaBgG8J37+dDuI2
         r04IQVdOrABM4ZrkxedfBmiXfATPdaUah0mB9xtMTb3Ld772cWi4Km5s4f9zliw2V/53
         QPmwoL/9Xos+Sdi863oMLlUNLSRRWS6OHkwr5M68hpk1k7/Qkx+XeRGJm0N+EGTpAi6/
         5JK4aNFQJXrISOOqdyGy6eLiDyKu/6LZQZNGwfTaW4xe8N/uLyNsPLi9arKNMMl+PCin
         8uDpv0/lIAOSoEHyjR5aglKDfY06scOpF3d0m5EusbfnHY6BHQ5IrA7OxD60ms7UiZL1
         sndQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431149; x=1797035949;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N/unNSISdyDIyooNd37G+7ugv5llakMG2Iq3tOCY+8s=;
        b=IZNHMnwCdbwysvN9u9SFs9zUIocB1AAuIYDQCC+LKyY1uEPzzhE0s4k0d8LByg6EG4
         VLjOCYGiSBI3MZEc6CS4IWVYkD5oqcFEAxItCSIZ3pPlKov3PoNLqTyKOwz3xgfzI37p
         ykM2+AuiH4SZvRvzVTZAaTLRur5w38Rw4cdol2OXPvL9H1Y0/MFz5OcWieNI0DLd27hI
         CjdXEq6XFNS1hFIqYGdpxjCip543Gs4Pt7d7SfxJMaxVkToziMhD5oAHN98OfOo0zrSe
         /YetZ0tJl7TijHkeWutgxFn5am2KShdDUrqIW1MlQOd65BaeFQ4CMs6/gCeiigblBLFX
         EGuA==
X-Forwarded-Encrypted: i=1; AL+hErHRmXFpIelDjO9gbsaMmOipCpNz9XyO7GcvrRy655fLdlAw1VTfgn4bpskvAlfY1PBItcc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjd5hRmy6sMqMAWI4sLCg25BeuSwgc5MkUbin8ON9JiCP6Yxe2
	4bYw6zZbs8iqg+ALUCiZ7HPGgIdQydqvf7uEYzYb0Dvq2aHzgrw6UCnjvt4EGMgD/Ccu0YUgUzU
	tdQ/z4g==
X-Received: from pleq13.prod.google.com ([2002:a17:902:f34d:b0:2e5:cb32:7849])
 (user=wyihan job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:fab:b0:2e9:5714:608b
 with SMTP id d9443c01a7336-2f1ba1a32cemr35777465ad.34.1796431149157; Fri, 04
 Dec 2026 16:39:09 -0800 (PST)
Date: Sat, 05 Dec 2026 00:36:35 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAJNcE2sC/x2MzQpAUBQGX0Vn7RRuhK3yALay8PPhlNA9Nyl5d
 zebqVnMPKSwAqUyeMjiEpVj9xKHAY1rvy9gmbxTEiVZ7MFuulmxzQ7qlEU4gimy3KRmKEA+Oy1 muf9lS01dUfe+H8aFWF9nAAAA
X-Change-Id: 20261202-tdx-selftests-ii-0e3968353b9e
X-Developer-Key: i=wyihan@google.com; a=ed25519; pk=cRi0fKzS5BMxlHyHY2pJv3w/1zcgfYKr6EYGYppdMYc=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796431148; l=1965;
 i=wyihan@google.com; s=20260319; h=from:subject:message-id;
 bh=n6RLK9OyKwaA7XbtV5ARz8qY4QrLhCECl0keocQ5i4g=; b=V8ndifOJaMsLW5Wisrt9r1onZP97xKfyyNBtint+P07Y47E6gabNTkfoHXg7w13QUgC1QCFJF
 npMnrKztW7bDoHiLV4CJ1wb2OLwGh/jCGde1Oevu28ga7yzN8KBW9Ht
X-Mailer: b4 0.14.3
Message-ID: <20261205-tdx-selftests-ii-v1-0-dd9f6b6fe20c@google.com>
Subject: [PATCH RFC 0/9] TDX KVM selftests phase II
From: Lisa Wang <wyihan@google.com>
To: Ackerley Tng <ackerleytng@google.com>, Binbin Wu <binbin.wu@linux.intel.com>, 
	Chao Gao <chao.gao@intel.com>, Chenyi Qiang <chenyi.qiang@intel.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Erdem Aktas <erdemaktas@google.com>, 
	Ira Weiny <iweiny@kernel.org>, Isaku Yamahata <isaku.yamahata@intel.com>, 
	Kiryl Shutsemau <kas@kernel.org>, linux-kselftest@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, 
	"Pratik R. Sampat" <pratikrajesh.sampat@amd.com>, Reinette Chatre <reinette.chatre@intel.com>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Roger Wang <runanwang@google.com>, 
	Ryan Afranji <afranji@google.com>, Sagi Shahar <sagis@google.com>, 
	Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, Xiaoyao Li <xiaoyao.li@intel.com>, 
	Andrew Jones <andrew.jones@linux.dev>
Cc: Jeremiah McReynolds <jmcrey@google.com>, kvm@vger.kernel.org, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org, x86@kernel.org, Lisa Wang <wyihan@google.com>
Content-Type: text/plain; charset="utf-8"

Building on the TDX selftests infrastructure merged in kvm-x86/next,
this series adds basic functional tests to tdx_vm_test covering:
- PIO reads and writes
- MSR reads and writes
- MMIO reads and writes
- CPUID leaf 0x1 verification

Since this is an RFC, feedback on the __tdvmcall() output handling
would be appreciated:

To support TDVMCALLs that return a single output in R11 (IO, MSR, and
MMIO reads), we add an optional `u64 *out_r11` parameter to
__tdvmcall() instead of converting all register arguments to pointers
(or passing a register struct). This keeps __tdvmcall() and its
callers concise and easy to read.

Series organization:
- Patches 1 - 4: Add IO write/read tests
- Patches 5 - 6: Add MSR write/read tests
- Patches 7 - 8: Add MMIO write/read tests
- Patch 9: Add TDX CPUID leaf 0x1 test

Signed-off-by: Lisa Wang <wyihan@google.com>
---
Lisa Wang (3):
      KVM: selftests: TDX: Add TDX_TEST() macro to tdx_vm_test
      KVM: selftests: TDX: Support single output in __tdvmcall()
      KVM: selftests: TDX: Add TDX MMIO writes test

Sagi Shahar (6):
      KVM: selftests: TDX: Add TDX IO writes test
      KVM: selftests: TDX: Add TDX IO reads test
      KVM: selftests: TDX: Add TDX MSR writes test
      KVM: selftests: TDX: Add TDX MSR reads test
      KVM: selftests: TDX: Add TDX MMIO reads test
      KVM: selftests: TDX: Add TDX CPUID leaf 0x1 test

 .../testing/selftests/kvm/include/x86/processor.h  |   2 +
 tools/testing/selftests/kvm/include/x86/tdx/tdx.h  |  49 +++-
 tools/testing/selftests/kvm/lib/x86/tdx/tdx.S      |  13 +-
 tools/testing/selftests/kvm/lib/x86/ucall.c        |   2 +-
 tools/testing/selftests/kvm/x86/tdx_vm_test.c      | 286 ++++++++++++++++++++-
 5 files changed, 342 insertions(+), 10 deletions(-)
---
base-commit: cbe54fc3462b3949ab27b9ae81fb9ddb509040c7
change-id: 20261202-tdx-selftests-ii-0e3968353b9e

Best regards,
-- 
Lisa Wang <wyihan@google.com>

