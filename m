Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722187;
	b=ni9lsfYbw9pjxwm3LmFOLginPQPufNHUCz2uHfAl7omF2fzcBIUhoidKFs4L0T2GQZAo
	 7a7KQHlJ4mtobczP9MCHtye4JFqX+BJjHf8Nzv7TVG0z6IlbdYN7ysmQ9k0J39732VkTW
	 zV2tX8gbTxun0C43aZsjT/2x6d6mlmik/i7Ufv7wyhEHollJ6QfZ1uOlHwTLcksclmvbY
	 8F1If1r8IQEU7/qOBVPMVk6I5UnogSvPEeE1mx69AHq5Tlo8M4yvboi4dvLaZ/c1C5WFp
	 RlMSdPKwBbrzV0pyI+zuqZX0LTPaZvgXv8cXXNbldjnPb2xyoiMmH3AhFrcYNesrj0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722187;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=9Q0il58Pee9n9mbIdJU2dQX4nRPLnOh9zvy3ifDWjsA=;
	b=Y5VdQUm7JyYuJn50g4TRSnV+wFSxJ9HlXHFUn1YdiY1lum5zSk7x+Sd/dXBTrkKagW7N
	 Y5mRy75GebXHI3eGVkfyKSlIYCZ+o8k+IDiIQ3OTxdDKoibJ7uf0hf8RRjqMtyxErMmO6
	 iIIGpAhbsGwXug/UqNfjgMDTa5VbYfelRAtj6v2zSYIDLy59AuKCPmkaqHEd0yUvmRA6p
	 rzGzGArRWXrEIC2yonbcn3shHtJJyYwAmp3E8dQ7x77vcOfnpj7KOHIlrA7Pyf2lg6Urs
	 xWL8priMVaOkpAy5Fq5w3QxVJS9SusNHAVA1RhlqKXQSHf2lm6feNqZhQ/nLJeQsBKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=isY4sWcU;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB19606A6A4;
	Sat, 19 Dec 2026 23:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DB19606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=isY4sWcU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:
	Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=9Q0il58Pee9n9mbIdJU2dQX4nRPLnOh9zvy3ifDWjsA=; b=isY4sWcUbhGtUNkn3xfj2vpbIU
	wk9K92JjumDr8AmF6Od6XWLTlsy9XkLo2UD9s3ZGJaQkvPBzJ+Lf6DaFHRjShqH7C/T1abgum51v7
	eHEKZ6HXjxgHAKMvUnAelF9O+icrsAU9OZHUb94q/QL0JP+bFl6IzhKlj0ORAvfphs41j+GIl3f6X
	IvM19X4BQdKkVWFdZpAi+9RSQRpFP/vBiaP3zvCYtG8lFnw+S5/XAzD6GRUSVNgMp3RohRFXneNSN
	165oyz5gGuPAxJUg0ve3vQcmeEFwDnx2cn12BoMtd3mVI0E76Ym98tc47MDTiwQsHmK7Aiw8eBVbj
	CNlPf+xA==;
Received: from mailer.gwdg.de ([134.76.10.26]:42790)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xf3f6-007czs-2r;
	Sun, 20 Dec 2026 00:16:24 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xf3f6-00000000MIS-3TLa;
	Sun, 20 Dec 2026 00:16:24 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Sun, 20 Dec
 2026 00:16:24 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <shuah@kernel.org>,
	<linux-kselftest@vger.kernel.org>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH v2 0/2] KVM: x86: Accept CS.L=1 outside 64-bit mode in KVM_SET_SREGS
Date: Sun, 20 Dec 2026 00:16:11 +0100
Message-ID: <20261219231613.308122-1-amirmohammad.eftekhar@cispa.de>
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
Content-Type: text/plain
X-ClientProxiedBy: MBX19-GWD-04.um.gwdg.de (10.108.142.57) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

Hi,

KVM_SET_SREGS rejects CS.L=1 when the vCPU isn't in 64-bit mode, but a
guest can end up in exactly that state, and KVM_GET_SREGS returns it.
The CPU ignores CS.L outside 64-bit mode, so the guest keeps running,
but as long as it stays there the VM can't be migrated or restored from
a snapshot.  There are three ways to get there: a nested VMX L2 entered
outside IA-32e mode with CS.L=1, a nested SVM L2 run in 32-bit protected
mode with CS.L=1, and RSM from a state-save area with CS.L=1.

Patch 1 drops the CS.L part of the check and keeps the EFER.LMA part.
Patch 2 adds a selftest that goes through whichever of the three paths
the host supports.

v2:
 - Patch 1: fix the history in the changelog.  KVM already ignored CS.L
   outside long mode when the check was added (Sashiko).
 - Patch 2: retry KVM_RUN with a repeating timer until the vCPU is in L2
   instead of relying on a one-shot alarm, read the registers back after
   KVM_SET_SREGS, report through kselftest TAP with skip reasons, use the
   SVM_SELECTOR_* masks, and set guest_regs.rflags instead of the VMCB
   field run_guest() overwrites (Sashiko).
 - The test stays separate from set_sregs_test, which only feeds
   synthetic values; this one needs guest execution (an SMM handler, L1
   and L2).  Happy to fold it in if that's preferred.

Tested on v7.3.9 on an i7-1355U (RSM, nested VMX) and on a Ryzen 5 PRO
8500GE (RSM, nested SVM): the selftest fails 3/3 without patch 1 and
passes 3/3 with it on both.

v1: https://lore.kernel.org/all/20261219154535.4082048-1-amirmohammad.eftekhar@cispa.de

Thanks,
Amirmohammad

Amirmohammad Eftekhar (2):
  KVM: x86: Accept CS.L=1 outside 64-bit mode in KVM_SET_SREGS
  KVM: selftests: Test the sregs round trip with CS.L=1 outside long
    mode

 arch/x86/kvm/regs.c                           |   8 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/x86/sregs_roundtrip_test.c  | 271 ++++++++++++++++++
 3 files changed, 277 insertions(+), 3 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/x86/sregs_roundtrip_test.c


base-commit: 692aec42b44998269c8c70b6160b127308bc9114
-- 
2.34.1

