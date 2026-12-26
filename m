Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265971;
	b=M60UbFmN//9sHvgo+O/8+qyeeaMVppLrj9luiLBYrJ85HE2utiuFNedyaONTMsc8Vz3e
	 X3v6pzvJxUFynnXybAq1w7rwu/OrnNrgSQzonGb+y5JCTXpdhLVh1lTxNM6xcdBuoW8R/
	 4DUCF4U6yQrktfreW1/Me2UmB/w5YqAlkd6BY2VfhLNW8Yp5S6nAgp8aC2FKbYWbU5JXp
	 6+CCZJCqxnT8sAY9ey50dWC0IQcw+uc6KHUZSBO9IlfEznAYyglkIya8xZXehL8ibb6Nx
	 txBy7cpa+El8mvFh9v/6zDI36ZKKl2Ur+IJWT88MCNCS7yHjYmkw5LFqW6Pdmt+UfMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265971;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=uu1VOTAdtevTYfyU8koVFDT7b5gGVJLlBY/U1Euk6fY=;
	b=5jwGKBcyyu/yxVlioA+qu4ZTKyEML8Iiuz9/N8BfZIf2ghkTrHivVSuzrcD8d/i4JSbI
	 dlfrNwFDUFAuGPpcAS8tX/UeEr+iIOuInzTY2BCpJ46EVhfpTxKdZBO4GS8Y8DhsRhLXX
	 u81ht8LdKIb205lCt0kyEbSnyuCpY4z0euHtfj9C7x0mito0rECi1306r2HDqisR5fWhr
	 lRV/bhYba5uVcHQI/zLqvIAkpxsNtclVqrFlKmt2mJ3SVe7s6qZ4PJ1Fsd63ay8NShy2a
	 XgLb7SmoSbDsXTmZZTpoE9v80hluwFAbJoIGyiy6cs9d0gBU4gIIeEgwEnJ+qksX/Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UndpZdQ2;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C4D606A31A
	for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 06:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0C4D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UndpZdQ2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=uu
	1VOTAdtevTYfyU8koVFDT7b5gGVJLlBY/U1Euk6fY=; b=UndpZdQ2dIApZ3QRxK
	p+e5vN6QS0jbD76iE0xddSleRrl533qLx1Lmu6i0VbcrrT03sNGEqo94kDmxx4t3
	UNFUiACOi5hvza+i9FPGG/peBQgEVMtUNp8Uex5KXZLPfu3oajna8eEaFM7FgHHp
	YI0kuWIiy3iBvf4XsP+/ZBSrI=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgCHKjcUXC9r7dfEOA--.22016S2;
	Sat, 26 Dec 2026 14:18:11 +0800 (CST)
From: xin guo <m18700951735@163.com>
To: qemu-devel@nongnu.org
Cc: pbonzini@redhat.com,
	mtosatti@redhat.com,
	kvm@vger.kernel.org,
	m18700951735@163.com
Subject: [PATCH] target/i386/kvm: Set HV_PERF_MONITOR_AVAILABLE when vPMU is enabled
Date: Sat, 26 Dec 2026 14:17:54 +0800
Message-ID: <20261226061754.1699696-1-m18700951735@163.com>
X-Mailer: git-send-email 2.43.7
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
X-CM-TRANSID:PigvCgCHKjcUXC9r7dfEOA--.22016S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrur15XF1fKr18Wr4fZry3twb_yoWfJwcEka
	y7Kr4rGrWYqrsrtay7Cw15Cr12vr1fCwn3ua1DKFs0k34kJa98X3yqg3Z7Xry8Za17Cwn8
	A3y7Wr93Kr43KjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRiHUD5UUUUU==
X-CM-SenderInfo: jpryliyqzvilitv6il2tof0z/xtbC6QPFDGsvXCOwNwAA3f

When vPMU is available, set HV_PERF_MONITOR_AVAILABLE (CPUID
0x40000003 EDX[2]) in the Hyper-V features leaf.
Windows HAL checks this bit to select the hardware PMU profile source
over DefaultProfileInterface.

Signed-off-by: xin guo <m18700951735@163.com>
---
 target/i386/kvm/kvm.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/target/i386/kvm/kvm.c b/target/i386/kvm/kvm.c
index 302621f30a..46a945d1e4 100644
--- a/target/i386/kvm/kvm.c
+++ b/target/i386/kvm/kvm.c
@@ -1614,6 +1614,9 @@ static int hyperv_fill_cpuids(CPUState *cs,
 
     /* Not exposed by KVM but needed to make CPU hotplug in Windows work */
     c->edx |= HV_CPU_DYNAMIC_PARTITIONING_AVAILABLE;
+    if (cpu->enable_pmu) {
+        c->edx |= HV_PERF_MONITOR_AVAILABLE;
+    }
 
     c = &cpuid_ent[cpuid_i++];
     c->function = HV_CPUID_ENLIGHTMENT_INFO;
-- 
2.43.7

