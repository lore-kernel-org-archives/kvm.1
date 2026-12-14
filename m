Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240992;
	b=cC2TeRnAPOiW9Ip3GwJ+4kP28bGAxfK0OFDLvWVS2yqDCm6skKwAdi7q4xuTcpNsTK2V
	 3jgwmP6f/XBYi0q6ZEwGkRhdCXOcm+JszMX51mOoqyn2MHuUNRVOA1dyHjgFkAZ6tMc4j
	 KfFTaREFuuHWc88xTOr16Q5znnwj6P2U0OPWfRTHTZuqljSVrU+LWdg31MY2qns5LCmyO
	 eyfbgt99Cix8ItMdD9nnBgjdWVrPon9LrqMT3VlyPpv18Mh6new6WssSMoTKuIrzcBSYf
	 +s7fGScbxTAe+vQU6RnthIkH2LoqWr2SiijJg8HJUkr7Nn/qNDhgKrHwv1Rolv4espg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240992;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QZjSJ+966dupVIO1+E4wYoVYbioLoyuEIskJORyy7Ho=;
	b=p5FPhnd3Bnzq/qyZlt6CR6Ze+46YQd1rRk3DXdcC+ycLDXkvXQCeYgly+oSGkOUuYD6h
	 jfg5C8QNX4Eh6/OKcoYLvSCmX55ab4ducn3FvBfY2WAJjKrvWY/RtgRx/a/tZ12bmA3Rt
	 ExVr43XLwWlTmWWvtWq4X6w3eQxMth9gKAqFBrzfwVAxhcjkRyw60t4E/5AgrNhAj8duX
	 1w8Vb8NjEP8Lv1fdNJTVOVRqBQcUDLg9DU9kswC9GMH2la8mSGApucOXXGwDrJh7Ct/3b
	 +BgX4IdBmDa1AqLLoXdHJ5dbneEcxkVeHzDGbprYsz69D54bi2t84d4Ib644CbxiMHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=krI9HpGl;
	arc=none smtp.remote-ip=91.218.175.139
Received: from mta0.migadu.com (out-139.mta0.migadu.com [91.218.175.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD533606A6A4
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 09:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD533606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=krI9HpGl
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vnmO/jHt0nt8wDY5IwVRh66g+49PozLYNsAaZpgMYns=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797240990; v=1; x=1797845790;
 b=krI9HpGlkwZje5wjZu2gpj1mcbWeYMDKBs8tDH1Cf3+4/ma6KacInjceiBNX0i5LawLhw6WW
 xBFA4rXqDFH5757ycm6+VAL6Cy3e2+/btw+tVHk3lraYn0pda+tAtfjLm9w4h9J01XgHRo4hBxd
 bst3Pjr7QYZmzmjfeZx+kWwA=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b467f155917cab3d;
	Mon, 14 Dec 2026 09:36:29 +0000
X-Mizu-Trace-ID: b467f155917cab3d
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Will Deacon <will@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Quentin Perret <qperret@google.com>,
	=?UTF-8?q?=C8=98tefania=20Ion?= <stefion@google.com>,
	Mihai Moldovanu <mmol@google.com>,
	Fuad Tabba <tabba@google.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 04/18] KVM: selftests: Record the ucall pool's guest physical address
Date: Mon, 14 Dec 2026 09:36:10 +0000
Message-ID: <20261214093625.3652669-5-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214093625.3652669-1-fuad.tabba@linux.dev>
References: <20261214093625.3652669-1-fuad.tabba@linux.dev>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A protected guest has to share the ucall pool with the host before its
first ucall, and only the guest's copy of ucall_pool holds the pool's
address.

Record the pool's guest physical address in struct kvm_vm, so that the
host can pass it to the guest.

Tested-by: Ștefania Ion <stefion@google.com>
Tested-by: Mihai Moldovanu <mmol@google.com>
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 tools/testing/selftests/kvm/include/kvm_util.h | 1 +
 tools/testing/selftests/kvm/lib/ucall_common.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/tools/testing/selftests/kvm/include/kvm_util.h b/tools/testing/selftests/kvm/include/kvm_util.h
index e2618877619e1..adeae7aebe48f 100644
--- a/tools/testing/selftests/kvm/include/kvm_util.h
+++ b/tools/testing/selftests/kvm/include/kvm_util.h
@@ -149,6 +149,7 @@ struct kvm_vm {
 	struct sparsebit *vpages_mapped;
 	bool has_irqchip;
 	gpa_t ucall_mmio_addr;
+	gpa_t ucall_pool_gpa;
 	gva_t handlers;
 	u32 dirty_ring_size;
 	gpa_t gpa_tag_mask;
diff --git a/tools/testing/selftests/kvm/lib/ucall_common.c b/tools/testing/selftests/kvm/lib/ucall_common.c
index 029ce21f9f2fa..3b9df5735e087 100644
--- a/tools/testing/selftests/kvm/lib/ucall_common.c
+++ b/tools/testing/selftests/kvm/lib/ucall_common.c
@@ -43,6 +43,7 @@ void ucall_init(struct kvm_vm *vm, gpa_t mmio_gpa)
 	}
 
 	write_guest_global(vm, ucall_pool, (struct ucall_header *)gva);
+	vm->ucall_pool_gpa = addr_gva2gpa(vm, gva);
 
 	ucall_arch_init(vm, mmio_gpa);
 }
-- 
2.47.3

