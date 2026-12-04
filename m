Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390832;
	b=lg7OkSVuWnJSVxp3YgQIokpCyfy5bvSX7BMUugCOk021jjmmZUjTX+BI2BNTWASanWPq
	 lArmB+WliDbfkQgN1WlADXxJhfQ1U2lYtD1xns9bm4UergZcymAMGSKvojPpOI7dVxsQ5
	 1bJ0MeFEooJ3fIxG2MhPR6H2081CgWOk0EA+yUm6jjmnzAt91awWWXrCnUgelqiEaoZRi
	 Azk2Zilnf7UFf4j3vw9m2UrH6OTPcpWttVhU+QwrRCNJUTazPWVkEpefI+M94/emNZpVl
	 lSLwppv3kTUMYIvcWyiICyntFflgvWgZp1GfHsoLeveAtIop7hYfe5w/ePrGoCAvHCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wkRYR6FugSi+5osnbdRcgC1a6+e0VqHK4bn37yWnX2s=;
	b=YY/SHCv6s3ufvqeDY1rEJ6MnIuVrwgQvf9+QYeeg+x7zCkMhbhuKgnUCb1uz0jGc3dLE
	 kmazO6/KpgbfmlqMCBajzjUpoWH8pMzcrcDYM0n60urStQYjOKNzJ9OKpAeDA/+DTOtlk
	 cNNgHAK1OT03eIcHbzobqHyFbqElCKoBXBqp9larmp9C8162mKmRDZIUwRyx7xLT+G8bj
	 tWar00/68EbFPZL8YZoJ87i0xcQlfvZbuEC72/6LUi63QBCv0TLoW6jRz93iwaLEbMLCf
	 atamdeqwMDqo9+xQlslsN8G5tMB3UvTeEjgxSzi2X0MtZ8P0em5sRwisHpSPwBAx/eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+w9hO1h;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1236F606A32D
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 13:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1236F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+w9hO1h
Received: by mail-pj2-f11.google.com with SMTP id 98e67ed59e1d1-3b542ebfbf1so204102a91.0
        for <kvm@vger.kernel.org>; Fri, 04 Dec 2026 05:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390831; x=1796995631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wkRYR6FugSi+5osnbdRcgC1a6+e0VqHK4bn37yWnX2s=;
        b=C+w9hO1hOXr38Pa0DkShGf74euoI85VGyy6NRAW+0jlRwNe5fDGkONE6pv3eE/faOZ
         txdXNA0DExvfb/jNgJRBUWY2AKkOsh8KuQAsAPkioNIjgEBGDiFMk/E8FCCJYxN4Xa1K
         17YybM6iGTl+5vDoJoI6t6tIwYR6MmLn8KSPYZ+7ZMIs+qpiV1z9oOGjL1QWPWMu/0nx
         m/RAy93n5IQt8jNRZb8o5VALgQG8PgX4smLW7gKhwglm9flq0h6OPhXNxa979zP1Qpp0
         L+poMS17fMwSxj9GyeKdK6/Sbe8MoTMRUsg9vQplNKOBW/dgKGM28+s5h2/QrOmPQ424
         fyTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390831; x=1796995631;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wkRYR6FugSi+5osnbdRcgC1a6+e0VqHK4bn37yWnX2s=;
        b=CtPhXgc3nvQUAc4OmgIv/49SZg7sLxnWeIF/G4IlZ5kupAklNzG6mMuNAjT8z6K5/d
         T4ANamEUYfelM3P1tjE/4IhdDUlv9KNFtYV5W1xU75Eox5p+YK0n2PMRKa3H65Wn+WOg
         IYp4JjOnVJkD9C16JZQwveVIxldQRFikdhPghBroKlYGt53/FpKRLRnJWZHpHMC7EoBq
         qcxt8XsMJOdMMJzIqO2RqQCZJ5tP1teTu6KNMAXMBSh7BsfMoY3yFZuoM6r/Mm70k+BI
         HsXk1v04dbrguYoWs8/fmRiHycZvTdlkkKVQjuYAKvXNd1qAqwMrBe/rySzqbz7XnSJB
         oJUw==
X-Forwarded-Encrypted: i=1; AL+hErGO1F8WUgz1uzIpeckho8nHbwa9UrZwggkijUZkv52jrAURsejrW1p0JE6dPsGdtZQxd8U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFph6tSBS8ygCUBphMb26uOtGIH6Gly78cBItkdmMxvdcExZZwb
	7Bpqnj+SEw/fcOgDK1dpVTk9vBFJtlbxQchDYQHrLbbq/+JOENGnG69v
X-Gm-Gg: AZFdTZcvt4xPKBf6K65fP4lmsBIU7ZOtEs5drZH5LyjJ0g2zT24agM1/qWRTP31zrer
	xA/yjNG7FGzSfK7+3MMzElufMhos1snBbpt852V6stQhFqEd48lnBDhZppu5gw9CEM/T2b1bSh6
	jDxKEVvBG+U8RoN/zJ5+K6Raox4Anmzrph1PjoZ049Cmo/2ofzwImwiT8o7Ij9kC7lGU6O1xG2h
	E2rbcAeI3u1Tl5lIpSvIe7h3O3VazjVBTF5JIImgEKmRmYubRf8L0Rsof5+NGUCAChmJhmMij8J
	8X6zkHfP9rYlVN3+7qE8an3c1eZqz6BCZWnNR3hzrPrD1ZKOZ7DS8kb6EClT/9HHhE/brhzp35T
	w3d1YJ7c9xvEmF/DS3YqG6rqo5TdBT9Z+pFiiXYQjs8bbo6mqrm1VOP40uzFdCHvY6Aooqij0GA
	3vk3fNqzAD1gaTTobpw3TIed4kxgxRRvoMENr/Cxkv0xW8wC/ghQZb+cM586K1WBc/nJOk+OZYI
	7ekNfTe43eGhLzwCBIq9OAyJCWSY+YYwQxJvfhJEaK+wuB262+Ih452Ro5PjUAyYj9mh6yzWv9k
	Pxpu6r6DZ/u61DBTGUCv8YZJig7Xe7+S/g==
X-Received: by 2002:a17:90b:58c5:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3b5e05d66ffmr1601313a91.20.1796390831279;
        Fri, 04 Dec 2026 05:27:11 -0800 (PST)
Received: from [127.0.1.1] ([2401:c080:1400:1cd5:5400:7ff:fe1a:9a4c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c407asm1572585b3a.30.2026.12.04.05.26.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:27:10 -0800 (PST)
From: "Bingyu.Xian" <shanbeeyoo@gmail.com>
To: Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>
Cc: Andrew Jones <andrew.jones@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Shuah Khan <shuah@kernel.org>,
	Quan Zhou <zhouquan@iscas.ac.cn>,
	"Bingyu . Xian" <shanbeeyoo@gmail.com>,
	kvm-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] RISC-V: KVM: Expose G-stage page table and mapping stats
Date: Fri,  4 Dec 2026 21:26:49 +0800
Message-Id: <20261204132651.413976-1-shanbeeyoo@gmail.com>
X-Mailer: git-send-email 2.34.1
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

From: Bingyu Xian <shanbeeyoo@gmail.com>

This series exposes per-VM G-stage page table and leaf mapping page counts
through the KVM binary stats interface on RISC-V, together with a KVM
selftest validating the counters across mapping, write-protection, huge
page splitting, and memslot removal.

While commit a92e6041c5e5 ("RISC-V: KVM: Account G-stage page table
memory") accounts G-stage page table allocations globally and per cgroup
via NR_SECONDARY_PAGETABLE (SecPageTables), userspace VMMs still cannot
inspect per-VM G-stage page table consumption or leaf mapping sizes
through KVM_GET_STATS_FD because kvm_vm_stats_desc[] on RISC-V currently
exposes only KVM_GENERIC_VM_STATS().

Patch 1 adds per-VM instantaneous counters (pgtable_pages, pages_4k,
pages_2m, pages_1g on RV64; pgtable_pages, pages_4k, pages_4m on RV32) to
struct kvm_vm_stat and kvm_vm_stats_desc[]. All updates happen under
write_lock(&kvm->mmu_lock) (or during PGD initialization), skip local
G-stages marked with KVM_GSTAGE_FLAGS_LOCAL, and decrement pgtable_pages
synchronously when page tables are unlinked rather than inside RCU free
callbacks. Matching x86's pages_4k/pages_2m/pages_1g naming also prepares
RISC-V for selftests such as dirty_log_page_splitting_test.

Patch 2 adds tools/testing/selftests/kvm/riscv/gstage_stats_test.c, which
verifies root PGD accounting on empty VMs, 4K pre-faulting, repeated
faulting and dirty-log write-protection without counter drift, 2M THP
mapping and eager page splitting (2M -> 512 x 4K, pgtable_pages +1) when
backed by THP and kvm.eager_page_split is enabled, and memslot removal.

Validation:
- Rebased on riscv_kvm_next (ffdc855900a8).
- RV64 full kernel Image + arch/riscv/kvm/kvm.ko (W=1): 0 errors, 0 warnings.
- RV32 rv32_defconfig + CONFIG_KVM=m (W=1 on vm.o/gstage.o/mmu.o): 0 errors,
  0 warnings.
- QEMU 10.0.2 (rv64,h=true,sstc=true) L1 KVM runtime test:
  * kvm_binary_stats_test 2 2: 2/2 pass
  * riscv/gstage_stats_test: 2/2 pass (4k_mapping_and_unmap and
    2m_thp_and_dirty_log_split), 0 kernel warnings.

Thanks,
Bingyu

Bingyu.Xian (2):
  RISC-V: KVM: Expose G-stage page table and mapping stats
  KVM: selftests: riscv: Add G-stage binary stats test

 arch/riscv/include/asm/kvm_host.h             |   8 +
 arch/riscv/kvm/gstage.c                       |  60 ++++++-
 arch/riscv/kvm/mmu.c                          |   2 +
 arch/riscv/kvm/vm.c                           |  10 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/riscv/gstage_stats_test.c   | 158 ++++++++++++++++++
 6 files changed, 234 insertions(+), 5 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/riscv/gstage_stats_test.c


base-commit: ffdc855900a894034a63a46d699e0326dea3c991
-- 
2.34.1


