Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798692821;
	b=u1EGVjoAWApCZPuOkrm31sJurqkzik2zSTyxzws1OEr2qnzCSIjjl9mnLEuiw8oS1R/H
	 vIjrg2EOvxJHGcuFzgonA+aLF9X/5dldh+uiTY0EpRncV3YBReWh+xRhj8/l6gDW7soK9
	 I4hRRwnXRrDMNAr7+klo63tW2YVGIw1rVXffcZRDZd8/7OJLO+KFzYGxnQ6JalZunL3+U
	 kscza0t1yCGCePzTrt4y/0KPoecLnwz1XEzsqLj5gzxQT5KR2LguirYXuME39mxDEa5LZ
	 A7JTjRIDseavzP6NEZgpC3/eGDRl/KPn7WHV5kQBv89rsRzy1fplYbvFJz3Sr3SRNFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798692821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n1y+E5CklsTw6VyU5P7I6zL5nR+bs3mcvU008G5yBSo=;
	b=oATae7BPggpkhLZ/vQbuumbLgGwgrKz8yaPB0+aFjf6ZEsKY/ETtR1lD6jmGzfpZdVor
	 rtcW+K9q/58/DSt6QxpkL86RRUDWXS/OsdfA0TqmeDFk1Lm/y8oum35dtGrPH3mNynX73
	 Qr6jDXIF1t/e26tbG0nnEXvaHuMiQKn2FT12wkHkJhTrin1bXtqQE7LRzIM0aXUYoCIGI
	 JLoDAD7Myrb7opnN4CZXvWG8sIin94NKetZC5oi74Lmc9hzIzQW4ZR9MPdhcQXpA6Jukx
	 zP6oLpPcj33uxsihepX6OGpqj20lMltsz3YSKXb9Z85mSRUu+8R6saeX9TlI0ug6QGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EKf+YutH;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F824606A683
	for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 04:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F824606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EKf+YutH
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38ac0bf9bbfso6946932eec.0
        for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 20:53:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798692820; x=1799297620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n1y+E5CklsTw6VyU5P7I6zL5nR+bs3mcvU008G5yBSo=;
        b=EKf+YutH7KHuJ1LApWEyx2QmjKv0nlUDySKIx4t8uAYrySdviqByIMFeKyC2Rowheb
         DSmigo72F+g+BZv0mHmWvECbOnDrkZcdn6Sc04w/TQdENKCmY+cU9bdFcLOIVe14xah7
         IGCmMeLwdokZdQfgCzSWNVkZMOoVkDyEXXyercV83cQos+HKOjQvxRLsGw06qs1L1Pvo
         EQyoJztHGQxnZVEX0C7ubGxfoTWbXyg9XQA99zL4BhBzsZkWdVFjqg6LrPnLTIeKd0+T
         V+2+7WgCZw1mjn3NmJyRpxs4ZlmVnAyiVQj2E/9jlVmISIO0ZMXwD58kcjBY+yQur325
         c20g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798692820; x=1799297620;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n1y+E5CklsTw6VyU5P7I6zL5nR+bs3mcvU008G5yBSo=;
        b=vP3C4qnU2B//M8rxQpDlLIx/RvZwF/bkkkwm384FO6ITx6R/ADPpEooQykWSFYXSRW
         haXHvLWEbpeAeL4LrUKC6epwXzHvUu0WEXxoRO8rmksocQ3UJTtwX5iM/KYj2XrWTp/F
         3b5qjbQC1VsQVrM4W9znNcPZ7iSBS6H1KcV6mXVdrF+iyF5JzACbArwmRE+S4d2X5VML
         mzLjfvDocfuhI6UUolZ1nRo318mbBkmG4zqyrhaCGIekEw0HRYAa4/Bdy/LwH4g9FRjM
         XN9O80yZxxjGTmOc1JIfwIlLxNvrwGm/WJ+jzJeNKieyGeDKypTgeLb/b4dWjQrBBXio
         Nwuw==
X-Forwarded-Encrypted: i=1; AL+hErHzN5pJFKuiWM0JnRBZKhJJZiRq7dJk3ciq+gBCJ6gZS55X33ThStalY/6w3s5EUzFY+So=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWuhEAJdhuw/WSuoBlXibZuB13mgAbx77ocREjaU2yvwUcL/Gj
	qTyHHR9+SSAYZKo8T/Vldr4AZK+paKTOrJAGjPbnC9ISAijP62NB6k41
X-Gm-Gg: AZFdTZeN0v1Y1g11ZrYh7+CcvaEoCMsUxZtzkVYYTQRHA9rIKi+ksjTKMsM+48VQ/3g
	fjdXJjcRNxMDM4YZfil8jnO8IFGcdAAMjbWwq2O7cFyedj3PNa48aWbFsv76CvSw9c1OXGFBBms
	21TI4uYQcJQ5wVW252L48QAKtLm0oNbWh6lVbFHcY7Wrl+u5Ul+Sq8o0BuaAo2/AzQmZiar3c6x
	bZpxmTcpq3i0+ukxCwHdrMxb+dWfN7DntzGPM29Rs3/l2xn9a6BioGt7B7HqTWBwr7XgsDw5J/l
	Xn3PXgdIYqfXhTggYBkO8LHrRvebgQ9y2jGQbzKLiNFf/wXh15CAoupeU5nk9ry0TOVWurlDdPd
	Tz3w/zzss3JWArZMp5Nu/F/w5ycB6LrwZGCGR2iS7QKDfVw47iZFS3P5lk589rAieo1LIYkVDFa
	LEzcB0GS3uMiNG/N/Sa5fdNm5ktKBa7dhtZKCil3umg+1RSNXS60YfG3Wz8aJGG1wDMSHYlnt87
	GbLbZZyDM+6+f/3/50fhxrapaHD8ZG52u7u3VwLHTRJwhl90hBe4wDFfnz7ZYwufbuc47VdO2HI
	SswGsJ8QtC9SiS8cC2Fd2z858CMgosYkWTeKiQPSYTsO4TqFrToH2bUgKT0OGuGdmh37PvBX2Zx
	w3Xo9e7vnjjvyOYNu6g/77fagH3+FCQ==
X-Received: by 2002:a05:7300:d505:b0:38a:9316:a3c7 with SMTP id 5a478bee46e88-38b18309a11mr41002526eec.21.1798692819987;
        Wed, 30 Dec 2026 20:53:39 -0800 (PST)
Received: from localhost.localdomain (c-24-5-74-208.hsd1.ca.comcast.net. [24.5.74.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm66992495eec.22.2026.12.30.20.53.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:53:39 -0800 (PST)
From: "R. A. Yin" <ryingp@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"R. A. Yin" <ryingp@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] KVM: x86/mmu: Don't reuse a root if the new MMU context needs PAE roots
Date: Wed, 30 Dec 2026 20:53:24 -0800
Message-ID: <20261230-kvm-pae-root-v1-1-ryingp@gmail.com>
X-Mailer: git-send-email 2.46.0.windows.1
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

Free the current root and skip the search for a cached root if the new
MMU context shadows PAE or 32-bit paging, instead of only checking whether
the current root is a "special" root.

For nested NPT, the level in the root role is always the host's TDP level.
The root role is therefore the same for an L1 that uses 4-level paging and
an L1 that uses PAE paging, and so a 4-level root can be found and reused
for a PAE L1.  But a PAE L1 needs pae_root, which is allocated and filled
only when a new root is loaded.  As a result, KVM walks a NULL pae_root,
e.g. in kvm_mmu_sync_roots(), and the host crashes.

  BUG: kernel NULL pointer dereference, address: 0000000000000000
  RIP: 0010:kvm_mmu_sync_roots+0x63/0x120
  Call Trace:
   kvm_arch_vcpu_ioctl_run+0xa02/0x1c50
   kvm_vcpu_ioctl+0x2b1/0x8e0

Normally a stale 4-level root can't be left over, as KVM resets the MMU and
frees all roots when L1 changes its paging mode.  KVM_SET_NESTED_STATE also
replaces the L1 state that selects the nested NPT format, but does not
reset the MMU.  The crash can therefore be triggered by any process that
can open /dev/kvm on an AMD host with nested virtualization and NPT
enabled.

Special roots are never cached, so skipping the search does not lose a
usable root.  The only extra cost is that a 4-level root that is current
when switching to a PAE or 32-bit context is freed instead of cached.

Found by fuzzing the unmodified shadow MMU code in a user space harness.
The harness and this patch were written with the help of an AI (Claude).
Reproduced on v7.4 in QEMU; the crash is gone with this change.

Fixes: 096586fda522 ("KVM: nSVM: Correctly set the shadow NPT root level in its MMU role")
Cc: stable@vger.kernel.org
Signed-off-by: R. A. Yin <ryingp@gmail.com>
---
Tested on v7.4 only.  Applies to current mainline and to kvm-x86/next.

I will send the reproducer to Sean and Paolo privately.

 arch/x86/kvm/mmu/mmu.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index 9a5c13e..b7d43ba 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -5461,13 +5461,23 @@ hit:
 static bool fast_pgd_switch(struct kvm *kvm, struct kvm_mmu *mmu,
 			    gpa_t new_pgd, union kvm_mmu_page_role new_role)
 {
+	bool special_root = !new_role.direct &&
+			    mmu->w->cpu_role.base.level < PT64_ROOT_4LEVEL;
+
 	/*
 	 * Limit reuse to 64-bit hosts+VMs without "special" roots in order to
-	 * avoid having to deal with PDPTEs and other complexities.
+	 * avoid having to deal with PDPTEs and other complexities.  Check both
+	 * the current root and the new MMU context, as the root role is the
+	 * same for nested NPT with 4-level and with PAE (or 32-bit) NPTs, i.e.
+	 * can't be used to detect that a special root is needed.
 	 */
-	if (VALID_PAGE(mmu->root.hpa) && !root_to_sp(mmu->root.hpa))
+	if (VALID_PAGE(mmu->root.hpa) &&
+	    (special_root || !root_to_sp(mmu->root.hpa)))
 		kvm_mmu_free_roots(kvm, mmu, KVM_MMU_ROOT_CURRENT);
 
+	if (special_root)
+		return false;
+
 	if (VALID_PAGE(mmu->root.hpa))
 		return cached_root_find_and_keep_current(kvm, mmu, new_pgd, new_role);
 	else
