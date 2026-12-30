Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660805;
	b=rm7WPbNJnj5vCb0MMkW+/yB4FRmXvqjG6y3NPFNdNrrgwM9ij4Ox94whAgbfjZmJayKQ
	 k4MmGoZPHZJbQ1Ube1qmNnSGWUP40a7lA1l22kVSjOfwLYqg96Wi3RMxNqdpW8YUWGXjX
	 eabpoqJ4K+dwFNNXzTlOpAdz+B+GJ+I/ASWS8Butp7DJcBSSj5oxq4yYLVRqgrDwwFNyH
	 Didop2nZN1AqrXcUuqT9grjASy3u/gzVV2nrtllKH/YoUzSJx1ZpP64d9z6cobv5Mv/NR
	 XQcmw+mgtGnQjqeEszF2ZnCaEODIrUl+U0Qx37fig3rRDnKT2KUi8+Eu4b46zn3Oclw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660805;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HnVTURWMnI5yG3GPp4fHomXoNFE3kWHgYwfjN/G3uF0=;
	b=xoFq73/nknk5A2A4sqq7tTPhSIFdc/wUBvOY0oHdjpqUKPQiOqjBaoMVSuvWoYFlUyFZ
	 USq3nk280U5QMl/l8qpONhfYTh3PlirMLfaX1BOMeKGJhPueY7iND4tU0YjrbjxUpIyW/
	 HydcNduvwqVWM8OSSpZIqzMy+YIbeLVz2LeqWboRBZoIQ3D9P5s4S70FvDagfWsjZBH1F
	 VrjM922KmebZibanKlx0gXbTeeBQG0+fQiLcWUiaic64PoFrFjq4WySTK+MwOrls5X84R
	 vnq+/ank/HPl03/ErYtO2dFuxLRKijCj0QeByb1KsT6C6boeySwJkP518uuWvfLJpQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnI5dqeV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCBFB606A683;
	Wed, 30 Dec 2026 20:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnI5dqeV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22BE21F000DA;
	Wed, 30 Dec 2026 20:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660805;
	bh=HnVTURWMnI5yG3GPp4fHomXoNFE3kWHgYwfjN/G3uF0=;
	h=From:To:Cc:Subject:Date;
	b=jnI5dqeV3Ei2GarJG2Fk3eIGGindg7/FstRqEDOGasHQaycOdN/J4HI3Mclo/g95O
	 vqWwvCPQDdThFjAkdOOabaIDCuzFWgqUoP2n+cXUz3qwkY7pB/aQ9RZryO0K4YRguy
	 Z9zt7ujtAY21llu45o4jk0VXFn11nt2SwXDluwdvho+Yz438dqBinaAGcHHMSsTh+M
	 rUKzf+JcBIC0YDm/gDb0/n+BAkL8wpoI4gcFRPb87DqQPR0De5aKST4wh1pAvn0rkU
	 h7izelo9VkOsjFIi3RsRarFqg7jbgWe9xSNbHX2LH5drrNo0D+5664qWiv+zwHrJ3j
	 wLOtRV/w5M6Qw==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Oliver Upton <oupton@kernel.org>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 0/3] KVM: nVMX: Fixes for handling PERF_GLOBAL_CTRL
Date: Wed, 30 Dec 2026 19:59:50 +0000
Message-ID: <20261230195953.608478-1-yosry@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

A few fixes for handling PERF_GLOBAL_CTRL with a nested VM:

- Broken sharing of PERF_GLOBAL_CTRL for a mediated vPMU when L1 does
  not load it on nested VM-Enter or VM-Exit.

- Broken restore of PERF_GLOBAL_CTRL when restoring into L2 and doing
  KVM_SET_MSRS before KVM_SET_NESTED_STATE.

- Not correctly restoring L1's PERF_GLOBAL_CTRL on hardware VM-Fail.

Yosry Ahmed (3):
  KVM: nVMX: Sync shared PERF_GLOBAL_CTRL on nested transitions
  KVM: nVMX: Load PERF_GLOBAL_CTRL from vmcs12 only on VM-Enter
  KVM: nVMX: Restore PERF_GLOBAL_CTRL on late hardware VM-Fail

 arch/x86/kvm/vmx/nested.c | 74 +++++++++++++++++++++++++++++++--------
 arch/x86/kvm/vmx/vmx.h    |  8 +++--
 2 files changed, 64 insertions(+), 18 deletions(-)


base-commit: 692aec42b44998269c8c70b6160b127308bc9114
-- 
2.98.0.rc2.307.g244b56dba8-goog

