Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589473;
	b=ki9JqPfk/m6yYZ7AC1tHZFO+pvM9I1XdTPY2uUlmjnZsJNtZW7DtX9eZCMginu27p+zn
	 w37lduy23RbGCNqJDT/9rEIq7XLMF4OdPmvv4CHI9pcn+6KpE2fDOtTfKrsftJZkmrVWq
	 OwHAFLW8YXbTkbt8Dd74TEiCdl49WXpcEoGZusqjZTnMJ5fmKa0BOpxnNNMztzyTiDQ/N
	 mnytAl9WFeXDkfqYjTLCKUeqSGqjKpmDGjl7IdzP7XDgUg+2rtudlLNNw2S/PxY7SLoqg
	 jBOERtqSYdfTvMh3/zPuY8eaAXxb+feHWs1pm+31cpC42pbZchrffyFdjtRIM3KEp9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589473;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8J2QUeiD2pY9G9qA+ezw5bbOx3n35QkarBoSQoHUX1E=;
	b=r8kHbPekrknjbN37kLMbc39GIidWZtIFg1GD8TiHqUz217a6HJ0sEm6/HH0kDe7ofqN/
	 mJisc+/MIEYxVU5wzi/mq9gIXFlDOWDDZlcmRQVezR3vEfnt4FH4td690iR1BMOdvS0K2
	 wJJmW4Fr/01nwOg9aOAXhBfnuyOs1MBtkmch6ij0KOoCnKMyeA2dN6A7wbncY9hpMmcaa
	 zCmTs0V874EcV06J0trirSaFFxc3LpWc6h2QwjbyJklIpwWMXlZRDR948kMvmcwVzbT51
	 KzBllRb8IBWlXfcOfTb/w88Gz0XG8LC8hqlFkXQb8unzGLhoNK1NFgvS8u96CVZtlDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=aKts1jeX;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B385606A31F;
	Wed, 30 Dec 2026 00:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B385606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=aKts1jeX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=8J2QUeiD2pY9G9qA+ezw5bbOx3n35QkarBoSQoHUX1E=; b=aKts1jeXbwP7
	A18pRL1c6bWdtBK4dl42uRPGOEykZtsQqEoNcKU/ROkyy54AtbVztUGQrDCKCivLaXJjHps/MO5QZ
	BJNpxvHFf7DVHy48Hah4BtlG+dQhHYtDd5xyED0dGS8vr9O4oxusPVJ13IPFMT7zebk8ak6ExWWw5
	IuNpysvcDmu5rdsK3rahA+mCWpbkRO4v7TO5rxH/Wbm3WvpqcTRY5cZyDPAd/bycBuK6fFH0P8VmT
	4T9SEX4aWsZQASong+FqIzjZonz1j0jaC2rvvUenLSaiqisVLZ/bgKMKt0JGLsHKclYDNm6AchsGS
	2VBy72qM6c9aoT/lAhlt7g==;
Received: from ch-vpn.virtuozzo.com ([130.117.225.6] helo=LekKit-T14)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <eva.kurchatova@virtuozzo.com>)
	id 1xihGw-003fCM-37;
	Wed, 30 Dec 2026 01:10:41 +0100
From: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Shuah Khan <shuah@kernel.org>,
	Makarand Sonare <makarandsonare@google.com>,
	Jim Mattson <jmattson@google.com>
Cc: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] KVM: nVMX: Expire a VMX-preemption timer whose deadline has passed
Date: Wed, 30 Dec 2026 02:10:29 +0200
Message-ID: <20261230001043.484219-2-eva.kurchatova@virtuozzo.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230001043.484219-1-eva.kurchatova@virtuozzo.com>
References: <20261230001043.484219-1-eva.kurchatova@virtuozzo.com>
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

Return '0' from vmx_calc_preemption_timer_value() if L1's TSC is already
past the deadline of the emulated VMX-preemption timer, so that the timer
expires before L2 runs, instead of returning a wrapped timeout. Commit
850448f35aaf ("KVM: nVMX: Fix VMX preemption timer migration") added the
function with this check, and commit 8d7fbf01f9af ("KVM: selftests: VMX
preemption timer migration test") dropped it.

The deadline is kept across a nested VM-Enter that is not a VMLAUNCH or
VMRESUME by L1: on RSM back to L2, and when KVM_SET_NESTED_STATE restores
it. If L1's TSC has passed the deadline by then, e.g. because the timer
ran out while the vCPU was in SMM, the subtraction wraps and
vmx_start_preemption_timer() arms the hrtimer with a bogus timeout of up
to an hour or more instead of forcing a VM-Exit to L1 at once.

Fixes: 8d7fbf01f9af ("KVM: selftests: VMX preemption timer migration test")
Cc: stable@vger.kernel.org
---
 arch/x86/kvm/vmx/nested.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index d0e09d59c416..e22a992c8e25 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -2263,6 +2263,9 @@ static u64 vmx_calc_preemption_timer_value(struct kvm_vcpu *vcpu)
 			vmcs12->vmx_preemption_timer_value + l1_scaled_tsc;
 		vmx->nested.has_preemption_timer_deadline = true;
 	}
+	/* The deadline can pass while L2 isn't running, e.g. while in SMM. */
+	if (vmx->nested.preemption_timer_deadline <= l1_scaled_tsc)
+		return 0;
 	return vmx->nested.preemption_timer_deadline - l1_scaled_tsc;
 }
 
-- 
2.98.0

