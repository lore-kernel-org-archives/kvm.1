Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798840096;
	b=Id+WvckN2o8jOMpRl8U4W/jRTVEYSDCLPGB9zeiANOYDbGeqyYkNgj5UpllG9LX5SmHE
	 xiZjPWunsZYV32087LlDFwxIWZ1ejicvacvy14vEhziln+wd+jCgduVZtIgVXC6kti3NN
	 j4cFKta1uHpCPSTY4BdZFBFnBDiJa1fZ2tPeVjXCQ674LTmblu21LUCvdsXaaLIKuZl6x
	 dIsx6RDemkblyxN9kzsrtJWo8i1NBUfvuWSHpMhZsskxbT6ELxweDt/nCCpOVazXL0TNx
	 42IUbffq8hOYX7xRuxRJIsWpTIIeeqTbnAszXKtx5xX9HLIGVTvkF4MRtMBN+896qJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798840096;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=DQ0S4L9ySP/vATnfZcqJbVhCxxWIcgVwITMa5JVndSw=;
	b=yo5ffC7a2t+btCJhZGAQDkCabZ681f/pI+E0zsWtTKCrzN51hdoLVg+E1kI0G2L0fqcf
	 PQjJYMCKcOgU/ZMk9x+FAJ4i0sCIzoUqCkw+kzXUw0mbiE0vzQlOs/Yp8cZU44YDYpENL
	 n5zS3JTcUA3Fa2QP5WHasWiuxTijoT17O5hT6rr5bEshVWimQ0ZBZnzu1APMAhMAXaF7A
	 Klxqdd1EWngHI2bV+OpYwEKD81cfYePG22GNEA+6RshjJnfAQSlnKzwO7gc6S2th9xsf4
	 IiU/hcHdUq1oT1SNQOhLYV7vmIZ7GvDZFBBikB9n8RQRMkzc9qCIO+VdtANUVZdzw7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BoCHoEOE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7002B606A31F;
	Fri,  1 Jan 2027 21:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BoCHoEOE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798840096;
	b=Pl5FYomFEMGtAO/lzkgaFTLFucL0JhfreZypc7Yr+teM9lLcE74qD/jZ+nTgJMc5wUBf
	 vet4ij+4UXrjzwHwp0qUno8UJQ8QiVeEaHhZdeHgKO2sSqvK8wjgEaxSMyQPWTPqYWX2n
	 8oY82yE0BpKxu59KIFWWBi6hvqtTh5JdBdITzvea9RmEuQwt+eBZdjOZ9QwzhF+GE8u+B
	 h/WR2pyH46scq2yikEThBGndSuP2JhxstKPDSiemGn4w7g1PzKQoI3leQGSQ1kbgL4GFR
	 cBj6lOkxVm3ptfUxLh39OwQHc++ctzKhjrcbTvRBSuD0N0Dm0rp2pYxeuXK5k2cPB6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798840096;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=DQ0S4L9ySP/vATnfZcqJbVhCxxWIcgVwITMa5JVndSw=;
	b=dakpkG8XTIx990cVTiOu7hEntiXE8o3muHFP6tY4nm2DtIGHujrOg/uZ9HDf9+d41IXb
	 GqR2orizmO7pDNqArinhpRUDVIoQxvTHKnpJHpYJ6DIHykmfLQm1sUrsf5wpS8WKB2hn4
	 +RyM5w+nuOgTTD41IQcD0ub5Ln7RZIbnWJd9k/d3yyTEZEeqZZeFX7nSpjRhtPwp8NJFu
	 L4WFFX3plg4zjo8v31kwmoPtydrrswaWvdruooq9lDpeqnxLJVVAXkIHQTQl3XYT7QNHW
	 UjukU57mwSR4PGvvw9aJUaQSNMkCbEH/f5BCGlw3mqe/6EmkUXCr2YdoyFvUE8LCypQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7CD981F000C4;
	Fri,  1 Jan 2027 21:48:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798840095;
	bh=DQ0S4L9ySP/vATnfZcqJbVhCxxWIcgVwITMa5JVndSw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=BoCHoEOEvPRlI+q38N74cZ4cgp9jpIWG2wApjLEa3k+ZpReKCsTRWtisB5far7/J+
	 7KGEJg+7ddrnSo4gfhfZ2W8twWXYd1ZbZ+NuiMc4RCN/sT6Y6xPwIMsF7VaTS8/w9M
	 SS484qVSrxTY/O/X8FVay/2LKRydj2re8gG2VpslIv6taS9yUeB/XWXT9JRuVMVAwq
	 ZQJzqKY5L2vWoA3cYzK22BwqLubg9dSOyIcV/PWOBZkX2qgEqoVE6ZZZ0MXx0/CP++
	 HtHpq7e9NB7xuMKsc+9bCMle1ViFSOwpl+Tdj3+jRQ3dtD3KkNYNM1LPRGAEaYIrbQ
	 J8QZMtl4ExY8Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CB908551E6;
	Fri,  1 Jan 2027 21:48:14 +0000 (UTC)
From: Chenrui Zhang via B4 Relay <devnull+zzhou5797.gmail.com@kernel.org>
Subject: [PATCH 0/2] KVM: nVMX: Expose Pause-Loop Exiting to L1 hypervisors
Date: Fri, 01 Jan 2027 22:46:00 +0100
Message-Id: <20270101-s2-send-v1-0-2622d92a7641@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AMBCF4VeRWWvCVNxeRSxKB2NR0kEk4t0Vy
 y/5z7lAyDMJ1NEFng4WXlxAGkfQT8aNpNgGAyaYp4ilElRCzqouM7rKdGIL0hDq1dPA5/fUtL9
 l72bqt3cO9/0A/xpct2sAAAA=
X-Change-ID: 20261228-s2-send-b4a39430d7e3
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Shuah Khan <shuah@kernel.org>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Chenrui Zhang <zzhou5797@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798839960; l=2708;
 i=zzhou5797@gmail.com; h=from:subject:message-id;
 bh=bHtk+Selcwf4WBoRppZ3nLjr12gjDBh+oUw69jZACQc=;
 b=qtxm85Z9GVoJjbd6vS7Q1crEC61yAxTIadJfEm1ZSXKvuimeOPykzg94JGgLrqHLqHcaTQA8n
 PtX7ongPGe1Ci0dI4EOcWvjiXbIDeT++a6N7/gSrZrdEot56EHH5t/o
X-Developer-Key: i=zzhou5797@gmail.com; a=ed25519;
 pk=lYObAy4s7Qrka8qQxVL+lip89k4vbt2ppKqA+L3XZYg=
X-Endpoint-Received: by B4 Relay for zzhou5797@gmail.com/default with
 auth_id=2022
X-Original-From: Chenrui Zhang <zzhou5797@gmail.com>
Reply-To: zzhou5797@gmail.com

Expose Pause-Loop Exiting (PLE) to L1 hypervisors when hardware PLE is
present, so that L1 hypervisors (e.g. KVM, or any hypervisor not using
eVMCS) can detect and yield spinning L2 vCPUs under overcommit.

Patch 1 adds PLE_GAP/PLE_WINDOW to vmcs12 using existing padding (no
layout/ABI change), gates the fields on hardware PLE, takes the PLE
control solely from vmcs12, and keeps L0's adaptive PLE window updates
from clobbering L1's PLE_WINDOW in vmcs02.

Note the one user-visible change for L2 guests whose L1 does NOT enable
PLE: vmcs02 previously inherited L0's PLE control but with PLE_GAP=0
(KVM never initialized it for vmcs02), so L0's PLE never generated
VM-Exits for L2.  Dropping the inherited control loses no L0 PLE exits,
but it does change PAUSE latency on at least some CPUs.  On an
i9-13950HX, 50M PAUSE iterations in such an L2 took ~880ms with the
inherited control vs. ~3040ms without it (bare metal: ~3040ms), i.e.
L2 now gets native PAUSE latency.  Patch 1's changelog has the details.

Patch 2 adds vmx_nested_ple_test, covering 32-bit PLE_GAP/PLE_WINDOW
VMWRITE/VMREAD, PLE VM-Exits from an L2 PAUSE loop, preservation of the
fields across KVM_GET/SET_NESTED_STATE both in L1 root mode and while L2
is active, and no PAUSE VM-Exits being reflected once L1 disables PLE.

Testing (kvm-x86/next 692aec42b449, as L1 kernel in QEMU on an
i9-13950HX host; upstream KVM doesn't expose PLE to its own L1, so the
L0 used for the PLE runs carries an equivalent PLE patch):
- PLE-exposing L0: vmx_nested_ple_test SKIPs on unpatched next and
  PASSES with this series; vmx_msrs_test, vmx_apic_access_test,
  vmx_apicv_updates_test, vmx_invalid_nested_guest_state and
  vmx_preemption_timer_test PASS.
- Stock L0 (no PLE): vmx_nested_ple_test SKIPs; the above existing
  tests PASS.
- The PAUSE latency numbers above were measured on the bare-metal host
  with an ad-hoc test (not part of this series).

---
Chenrui Zhang (2):
      KVM: nVMX: Expose Pause-Loop Exiting to L1 hypervisors
      KVM: selftests: Add nested VMX Pause-Loop Exiting test

 arch/x86/kvm/vmx/nested.c                          |   7 +
 arch/x86/kvm/vmx/vmcs12.c                          |   5 +
 arch/x86/kvm/vmx/vmcs12.h                          |   6 +-
 arch/x86/kvm/vmx/vmx.c                             |   2 +-
 tools/testing/selftests/kvm/Makefile.kvm           |   1 +
 .../selftests/kvm/x86/vmx_nested_ple_test.c        | 144 +++++++++++++++++++++
 6 files changed, 163 insertions(+), 2 deletions(-)
---
base-commit: 692aec42b44998269c8c70b6160b127308bc9114
change-id: 20261228-s2-send-b4a39430d7e3

Best regards,
--  
Chenrui Zhang <zzhou5797@gmail.com>


