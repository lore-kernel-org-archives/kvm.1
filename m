Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797627607;
	b=SxeYzrAHfo5bT0ehJ8EAjXRqd+52Y/+rGEVBH2SwQjU+y/CG8HrlHr3OJnXCLMw3nRRi
	 zCJQ2shufoSpX1lnHq+vNFCS2sezzQBTgr8N0KicjjckHrhZabm5qdZKIoYuB26R5iasc
	 u7Ea9UxWU6g1xc+6RJsnXLxqHBaFCM02/yWXFDzC3eELpEFjBlRIek2PkvvWXk6IiURs+
	 wIloTZqi3aSKOXO/t+/NGjwqZltQs2pedkHX/yYfpDNNZslkiWUc6teLwi5TQgMT3UGCM
	 +9X+6W49C/TNZMvMxm3qVTDZwqFpmCuUKTaWaTfhDlspqQJ0H5zrk97JH4vDtvIgvcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627607;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=FGyXhMb3CdzwaPoglRzaUt4VV6ZiK3pCo5O2HHeGXjI=;
	b=1EhQUTxb0iM19CRJLE+Ug5RxaI91yVZ9ZgnvyHpG/VTgm4mAYxbvJeyAXDZyaO1D+oCA
	 ov6kF+ZRlx5zDnhaHO8Lr2BKP+UGwJ6SkN/rnLwAaNqduYnHQO83WpIUjoJJBhUG6V3Nh
	 Gnt70FMccGDO6mugbLOhkQP/GKe11zl2tABeFLdctA5VSiRYM4zBTmMK2gKKDTRZAFMxu
	 b660i58lFoMz4GUrIZalaRqcQGyHMj3VHro+d0sNlWJRdIUAj5HvFPQ+c5iqAtPO+rOr7
	 jsHrn/teyiBamRal0wJTVbrw87imoNQZnqXVUYmd0WleXnXzMOsaIAaYWtHoe5Oto9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gWWKrV0e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E37606A32D;
	Fri, 18 Dec 2026 21:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gWWKrV0e
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797627606;
	b=pDpRYmOWHXOfcXN/M/wwrwL6h9k2oxzaXYQpVu/QBWbM/ACkRoCTx/j64mLettlBGCUN
	 xe0cYfhdXJwq91uO6K0COocjtZ6OOFpLCSnM3jOCd+HTIrt+jzDWDtSPyxO7aab0Buvdy
	 FdMDmUjmggecRRDKy4F8C6bXo/tUtJiXzbRlkd+u5XlpQJ4ocUALWqr74Kghj7Vh/Vexs
	 DWjmt+5xNKkU6aeBxyKstEpFb+LOVPp2zGRA3keYm9UqkcVGmZQE2Isr+lfCrk7zVslQX
	 0m6NHPXd7FufuYjzTxw1EPKDwf0puqhxs4UTyEt/3ttc+b0qamd7rBA9eYEKT8jvP2Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797627606;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=FGyXhMb3CdzwaPoglRzaUt4VV6ZiK3pCo5O2HHeGXjI=;
	b=iLxpKs9B7MYYtfoaFx5k8BP/rQVMOEF3NNefwSn895T7R6OR3I7TbyU56s0CwY8KCTUo
	 c/u/cNJJohCr4rdMIq43G0rb5blmfmsh7ftAptuJV1NZJJH40zSy+ZJyo/vzsHAF8Yq4c
	 YVstYsn0z8iBqAkKUqOUvynbxr858st3XmMx/bdx8hjqe1JA1XBhuX5Ok3lDv0CR4VAAP
	 RPK3Xba1twPRkTkY1cCEWEbnxDW7ZqI0T5NY+tp9x5sNU9/K577hSV3IBvjXDFIk9wmkZ
	 7Ic10rymdZPN/IB4Fof0F402YPKoofNUNR/wvzU85rSuIafVOva6AG64P5qvAWk/Q4w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DE5E81F000DA;
	Fri, 18 Dec 2026 21:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797627606;
	bh=FGyXhMb3CdzwaPoglRzaUt4VV6ZiK3pCo5O2HHeGXjI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=gWWKrV0epLVy6oxMs1NotSrXZo9aSvi0bB2ajXItGJPvkMFxQBW0y48W0D09aFF5i
	 gf4oAHygNxicrtf9tV4eWtpZEf+sm0vUtyPjZIcR/qKfKMDeSbDiZgTrBBOwChmu+h
	 StfoKuNuZV1S78xf9+n/m5ZUDx1I8/T5FkmnEAp1LeP7sP0tXPyPzHmqHTCCVFw8jq
	 kCek53NYyor/+ziMccBFTcVwUqzOjqN6PC0MfDZcaTqCC+GpuYDTCyxp2vJL2Dlw+Q
	 EBvG+cegRrYXkrnNrdgwDQlPdER5ofsWCIObNukW3N7HcR3yrr8u4YWO2H4JPHEYnt
	 Cpk2BC1LAoASw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6AE13554D7;
	Fri, 18 Dec 2026 21:00:05 +0000 (UTC)
From: Ahmed Abdelfattah via B4 Relay <devnull+me.ahmedabdelfattah.dev@kernel.org>
Subject: [PATCH v3 0/3] KVM: x86: Define when MSR_IA32_TSC_DEADLINE can be
 filtered
Date: Fri, 18 Dec 2026 23:00:02 +0200
Message-Id: <20261218-kvm-msr-filter-fastpath-v3-0-6ad3cd764325@ahmedabdelfattah.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQrCMBBFryJZO9KJtrWuvIe4mCRTE7VVkhgU6
 d1NK4KbroYHf957i8DecRC7xVt4Ti64W59hvVwIbak/MTiTWchCViixgkvqoAseWneNnA+FeKd
 oQSvZsCmrhtcs8vfdc+uek/lw/HJ4qDPrOOrGhXUh3vxrSiccd79KPVtJCAUUqkbCLclNo/ZkO
 zakDF9bipHsynASYzDJf+V2XikBQZe1QdLZbHBGOQzDB20NCWwuAQAA
X-Change-ID: 20261216-kvm-msr-filter-fastpath-cb29ed569e3e
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
Cc: Alexander Graf <graf@amazon.com>, kvm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Sashiko Bot <sashiko-bot@kernel.org>, 
 Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797627604; l=3702;
 i=me@ahmedabdelfattah.dev; s=20261106; h=from:subject:message-id;
 bh=K6poBXFLjEUGENNqWEl/edxeCoR2CWIywenK+GQreJw=;
 b=724lGx1ZraeNP/0yceweIunn32F5/oxiR3Vzr7heVl6wmLd3POxKPjxWibFgxQ0N2LwsnrHWH
 glBtWWetyY3Ddedp9WEnRX6iwGmCh8k1MltbOiOcC69lZ9tX9XA5lQK
X-Developer-Key: i=me@ahmedabdelfattah.dev; a=ed25519;
 pk=DHEHKU4PddrkJ/iYMZpwyyXsFyIQ6ySjTttKLrt9YqI=
X-Endpoint-Received: by B4 Relay for me@ahmedabdelfattah.dev/20261106 with
 auth_id=1438
X-Original-From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Reply-To: me@ahmedabdelfattah.dev

KVM handles guest writes to MSR_IA32_TSC_DEADLINE in the WRMSR fastpath,
which doesn't consult the userspace MSR filter, so a filter that denies
writes to the MSR is ignored.

Per Sean's feedback on v1 [1], don't check the filter in the fastpath,
and instead document that the MSR can't be filtered if the local APIC is
in-kernel and TSC deadline mode is advertised to the guest (patch 3,
the patch from v2).

Sashiko pointed out [2] that the fastpath ignores the filter outside of
that configuration as well, where KVM drops the write: with a userspace
local APIC, and when TSC deadline mode isn't advertised.  Patch 1 is
Sean's fix for the former [3], with the comment touched up, and patch 2
handles the latter.

Sean, patch 2 is the one thing here that you didn't ask for.  If you'd
rather not check guest CPUID in the fastpath, the alternative is to drop
it along with the "TSC deadline mode is advertised" condition in patch 3.

Tested on an Intel Core i7-7700HQ (Kaby Lake, no APICv), with the
patched kernel running in a KVM guest and the tests running inside it,
i.e. with KVM on nested VMX.  A throwaway selftest that denies writes to
MSR_IA32_TSC_DEADLINE, with and without KVM_MSR_EXIT_REASON_FILTER, and
has the guest write the MSR, shows whether the filter is honored:

  local APIC   TSC deadline      base   patch 1   patches 1+2
  userspace    not advertised    no     yes       yes
  userspace    advertised        no     yes       yes
  in-kernel    not advertised    no     no        yes
  in-kernel    advertised        no     no        no

I left the test out, as the selftests library always creates an
in-kernel irqchip for x86 VMs.  I can add a way around that and send the
test if you want it.

The x86 KVM selftests, built from kvm-x86/next, and kvm-unit-tests (with
kvm.force_emulation_prefix=1) give the same results with and without the
series.  On this setup, vmx_preemption_timer_test and kvm-unit-tests'
vmx fail intermittently and vmx_vmcs_shadow_test times out, with and
without the series.  Also built with KVM_INTEL=m, KVM_AMD=m and
KVM_WERROR=y, plus KVM_SMM, KVM_XEN and KVM_HYPERV.  Not tested on AMD,
but the fastpath is common code.

[1] https://lore.kernel.org/all/ayPosHeWqK0erOzy@seanjc-mac.roam.internal
[2] https://lore.kernel.org/all/sashiko-outbox-277968@kernel.org
[3] https://lore.kernel.org/all/ayVQ5YckJPW_ubAT@seanjc-mac.roam.internal

---
Changes in v3:
- Bail from the WRMSR fastpath if the local APIC isn't in-kernel (new
  patch 1, from Sean). [Sashiko]
- Handle TSC deadline writes in the fastpath only if TSC deadline mode
  is advertised to the guest (new patch 2). [Sashiko]
- Adjust the changelog of the documentation patch to the above.
- Link to v2: https://patch.msgid.link/20261218-kvm-msr-filter-fastpath-v2-1-c57d1ac0b7d1@ahmedabdelfattah.dev

Changes in v2:
- Drop the fastpath change and its selftest, and document the
  restriction instead, as suggested by Sean.
- Link to v1: https://patch.msgid.link/20261217-kvm-msr-filter-fastpath-v1-0-0b71a18a249b@ahmedabdelfattah.dev

---
Ahmed Abdelfattah (3):
      KVM: x86: Bail from the WRMSR fastpath if the local APIC isn't in-kernel
      KVM: x86: Handle TSC deadline writes in the fastpath only if advertised
      KVM: x86: Document that MSR_IA32_TSC_DEADLINE can't always be filtered

 Documentation/virt/kvm/api.rst | 4 ++++
 arch/x86/kvm/msrs.c            | 9 ++++++++-
 2 files changed, 12 insertions(+), 1 deletion(-)
---
base-commit: f03e9a4f0579f53cb258933107a4788bc67c98b5
change-id: 20261216-kvm-msr-filter-fastpath-cb29ed569e3e

Best regards,
--  
Ahmed Abdelfattah <me@ahmedabdelfattah.dev>


