Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798134657;
	b=CO3LMYh+ZlxHDsWRaKcE1/0yfl3T6jVon/rNWTGaaQEYtM9xayCJTOqMjl/fc6zLKec4
	 KIhU8Np+IxIcXzwNgIkeS58w05JMulVF2TgHR81NGItZ0JJxHmwRkr4gKf/tsGbmGmGvZ
	 NG4mlhyaZIPRLCQGZxd+IUGdT0MSziFiUS2Ms0qdpQ/C3gPy7k7a07iMgV5kq/UUXDdLq
	 SOTLyovK9yLTJq5zKO4PC1naeTXD34XOI+uIaeWZGNXahbS6Kufm+u1fAUImF0E8nOiv+
	 q6+v9L3+YhMYZI2h/r339safU1lNwcstV13XzRBRlPdTDFVm+SuuoG6EQYFQqlUhIiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798134657;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=d4en3wD/0cO6KnRkOTENnQhxOcLtDZIuT0J0AbMHY3c=;
	b=Nm2c4CHnF+bwzXPBmvgVpV7vyrQkneR8uPPz7CiuJHIHRm8yh35vo59bIUJaWf3O2FAw
	 wtHrc+XugQGA14UwT+3bFUkvL8JFzPSLgSaFIyPf7HUwmNMoqbXlQOV6CZtEWxufd4tY7
	 ajkxkL7COvjFjRaxH0lQW5wA0e7ZyKVZ4tz/nCjcqyL2yA/s9LORnSyeU88AEwEPP4o6B
	 OylRAa1xSVsRua6e3Tk/Vcs9O7jOuztwMOIE4OwdaT3F4QXQJ70QJuwAi1qv7Q2/fCBPR
	 Ts/RfgMkxG3Zc++BmQBLCXTacsGXHw312Ynoc6JXdKLQVgfmgosZMgxpRv+6hNHD8+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngX1zlGc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3389606A31A;
	Thu, 24 Dec 2026 17:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngX1zlGc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798134656;
	b=bvjgE8b7wDI7/Twl7QoA8PUPLS9EXlrp9E2lR2/0bVeCK0jIVcE/deaIiS1WLlGfpyWH
	 CkQFszmXfNoXzRETaDPL5Qp0mPtT8o/s2swNxNntLp9Cu030BQgbfJ2cnVMbW5hYYbcjx
	 psR0fie65/FSPe7GAoiXgtZ2JUtzF1sxFnQjJjktRcIPHTLe8f2a10dOEXh81USnKLsvD
	 8jtlqsRYUMP4w74X654AvrEEGQvFNYQtJ0P4jcTEcFWTpdV1p72HyJfX6yQAnDlsMO0Xu
	 QCX7sOjgFwBR+hwl7dZuzxgbxVQOAMyX8LClDCloNSAXkAtlDY7dPb7U1zWkMiKk40Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798134656;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=d4en3wD/0cO6KnRkOTENnQhxOcLtDZIuT0J0AbMHY3c=;
	b=E4Y/RuwgxDoV8M+xFOGxhEP0Kvg5cJnoSNBpaPLvx/qtPeQF+BASvSihXOUlD//or4kF
	 JWa5TEBRW295fxkJyHeWpM6IK/qUrJ1YLBsZQPiQg36oNS+S1JiUe7OKmb9V43awUs0cW
	 TbwMxLnblR0fu4hlNe9vwkp5aV11xWvYts5BAMTrRQtAcv93bkKt2NmnVlnyXodr8gaip
	 Eb7OHBFKyMJBTQUV/GxgeY3iSOfS3JlJ816z84R3+OMqpCkeV35gtd5xD5tVPRGab409v
	 +bGKbrOiZVOS1uoTSCtM7HKv28jAhuySghxCIIGQnySc4Se0ZNkU7FVoRa4plqyTR4A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4BF461F000D9;
	Thu, 24 Dec 2026 17:50:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798134656;
	bh=d4en3wD/0cO6KnRkOTENnQhxOcLtDZIuT0J0AbMHY3c=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ngX1zlGckjyJb8OGD6v9o1xT9TCnai9LMjCgNNdz3hUAHX4yx30+lv3tgtdZCJ8so
	 bdvGeT2S2uHwWU5jcE/qwp2oh4wTzUE9s9TRc0lr4/IGf1e9skjbplqU0pq0Val5Rb
	 EmsRTkXVhYpAH69gHjbfb65y4u/PtjlxgVJrx7MmlqjJ7orpYCimsYtM4901hLqa90
	 NwBP2iqYfwaNjnzMVS3cUjoyAUgioQ8i/RQe/xvt+ixrmPN5Z1sOwUajcX97jTMvGy
	 jN7kEDXkWWlbZyGobc+ofVmMgYp8l7yZjetuhwpSue1qdyzmUKPZ8Rywh17U6jjYCQ
	 GsVlN/xiXBROQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D0E115764F;
	Thu, 24 Dec 2026 17:50:55 +0000 (UTC)
From: Ahmed Abdelfattah via B4 Relay <devnull+me.ahmedabdelfattah.dev@kernel.org>
Subject: [PATCH 0/3] KVM: nVMX: Fix KVM_SET_NESTED_STATE in SMM without a
 current VMCS
Date: Thu, 24 Dec 2026 19:50:52 +0200
Message-Id: <20261224-kvm-nvmx-smm-vmxon-v1-0-4be7f5c5a435@ahmedabdelfattah.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBCF4avIrDtggkTrVaQLjVMdS6JkNAji3
 Y129fgW7z9AKDAJ1NkBgSILzz5BvTKwY+sHQu6TQefaKK0M/qJDH92O4hymnT12FbVFX5p3VVp
 IxyXQl/cn2nz+lq2byK53Cc7zAu1AfTx2AAAA
X-Change-ID: 20261216-kvm-nvmx-smm-vmxon-b8ea4d76987c
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
Cc: Vitaly Kuznetsov <vkuznets@redhat.com>, 
 Jim Mattson <jmattson@google.com>, kvm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798134655; l=2725;
 i=me@ahmedabdelfattah.dev; s=20261106; h=from:subject:message-id;
 bh=lHGqQA/Qotxp68DD8RFXP58UvRBJCtNtUqB8uv7+OFk=;
 b=slFGj835ntdrpbL7f5hzMnhsXVSFzG2CE6ZEvxh/fcYywvzMgP2MU0mztqgdqov/PBVRekf6B
 WdgCGHYXDsmD4WUoWLFQ0llKGn1Qfd6md84846XxO7/ZUppu6cvubMN
X-Developer-Key: i=me@ahmedabdelfattah.dev; a=ed25519;
 pk=DHEHKU4PddrkJ/iYMZpwyyXsFyIQ6ySjTttKLrt9YqI=
X-Endpoint-Received: by B4 Relay for me@ahmedabdelfattah.dev/20261106 with
 auth_id=1438
X-Original-From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Reply-To: me@ahmedabdelfattah.dev

KVM_SET_NESTED_STATE returns before it processes the SMM flags when the
state has no vmcs12, i.e. when the vCPU executed VMXON but has no
current VMCS.  A vCPU saved in SMM in that state comes back in VMX
operation while still in SMM, so the SMI handler's intercepted CR4
writes get #GP.  Patch 1 fixes that.  Patch 2 adds a nested state round
trip to nested_set_state_test, and patch 3 adds an smm_test stage that
saves and restores the vCPU in SMM before a VMCS is loaded, then writes
CR4 from the SMI handler.

Only userspace that restores the vCPU events before the nested state can
hit this, e.g. the selftests' vcpu_load_state().  QEMU restores the
nested state first, so for any vCPU saved in SMM in VMX operation,
KVM_SET_NESTED_STATE fails with -EINVAL, as the vCPU isn't in SMM yet.
That's a separate problem, which this series doesn't change.

KVM still accepts a state in SMM that has a VMXON region but not
KVM_STATE_NESTED_SMM_VMXON, with or without a vmcs12, and leaves the
vCPU in VMX operation in SMM.  KVM never saves such a state, and
rejecting it would change the ABI for both cases, so I left it alone.

Tested on an Intel Core i7-7700HQ (Kaby Lake, no APICv), with the
patched kernel running in a KVM guest and the selftests running inside
it, i.e. with KVM on nested VMX.  Without patch 1, nested_set_state_test
fails, as KVM_GET_NESTED_STATE no longer reports
KVM_STATE_NESTED_SMM_VMXON, and smm_test gets KVM_EXIT_SHUTDOWN at the
new stage (the #GP is delivered through the IDT KVM sets up on SMM
entry, which has a limit of 0).  Both pass with it.

The x86 KVM selftests, built from kvm-x86/next, and kvm-unit-tests (with
kvm.force_emulation_prefix=1) give the same results with and without the
series.  On this setup, vmx_preemption_timer_test and kvm-unit-tests'
vmx fail intermittently and vmx_vmcs_shadow_test times out, with and
without the series.  Also built with KVM_INTEL=m, KVM_AMD=m and
KVM_WERROR=y, plus KVM_SMM, KVM_XEN and KVM_HYPERV.

---
Ahmed Abdelfattah (3):
      KVM: nVMX: Restore VMX operation in SMM when no vmcs12 is loaded
      KVM: selftests: Test restoring nested VMX state in SMM without a vmcs12
      KVM: selftests: Test SMM in VMX operation without a current VMCS

 arch/x86/kvm/vmx/nested.c                          | 15 ++++----
 .../selftests/kvm/x86/nested_set_state_test.c      | 44 ++++++++++++++++++++++
 tools/testing/selftests/kvm/x86/smm_test.c         | 36 ++++++++++++------
 3 files changed, 77 insertions(+), 18 deletions(-)
---
base-commit: f03e9a4f0579f53cb258933107a4788bc67c98b5
change-id: 20261216-kvm-nvmx-smm-vmxon-b8ea4d76987c

Best regards,
--  
Ahmed Abdelfattah <me@ahmedabdelfattah.dev>


