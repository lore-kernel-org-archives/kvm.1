Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695203;
	b=ILk36k/sGtQl+QH9YetX0r/jDog5/0rvmAhMi3o3RQeKvjTxhMzylIQBTjtUkaoWdh6T
	 69AZmQHXrMBisNXiIddT7zYhcGng1Cn7dIKDEyvkJud5GJeBhUWN3YVeB8GxLSPLAxLyt
	 c+JWtBqI2C2bwZpQN+ZjSGGX3HkyunEdv0NoSJqZ2nv158+RWvjdrB9xbDIyRGvaTqp8U
	 7q1h7vCVSIC9iEPL5gl9vt9XmxUiJWX5uJs/fmD08ZvreeB66QVAbeMAw3FyHxgbZ8bGX
	 ViuO9oUr0pRQaIjRMoiphPs01umN39Wt0Fd1VL4uRnQ1E7tT7sRUucwC3BKIgmxizyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695203;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=wgvbvCGv8RRr35F6gb9axNc+s13fJTWJwDB086mN17o=;
	b=MjiROLEaYea3RxualQ36ilie+43vLIbEv+i7hE8ZK48s7DMW9Gh9EISM3ANzIxGdL3uZ
	 XBTrJ7/wzLA6EIQAbzpw0OgGbmGvcz7V+vKJNx0pV0dl93RQydL3VHhtINk9VAMg4vAxW
	 EdV6B2av9rdbtfDN3+Kvvp/yiA3lDkW9Pn1kgAHMV8h0aumsdFpPx/TqWFQd6NF5ivyeH
	 UbmbYuO3OuuGhmPmgfdm4J2xqf1Xmvifun7LwswFBo9moBJJ/0+p0xTBAM6NrrBH9X08T
	 M5f3QX25QHGMXv200Nm7KRD49D8u14VyNvyHY2EWyfZYO7C0XXOZgxa/wHW/RHbSWbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=YRineA4g;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0221C606A689;
	Sat, 19 Dec 2026 15:46:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0221C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=YRineA4g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:
	Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=wgvbvCGv8RRr35F6gb9axNc+s13fJTWJwDB086mN17o=; b=YRineA4gC53nCSbj9Xw93LOdBG
	EoQx/94DzNUW8WuGs5MBuZBxFjCn5/w6HWjMDZaXWaaY/YfXO4ASg5yvzCt2CmPjcY4F8zRYegVyt
	waGCYcJmT4CIsjI9llyMyp6MNO/wlj3HqvlYWJQ0+lQiXxJbHD6OoHiiPFlEwJwCrH0bqTNkuFKi1
	jHXNKim8m5cGMODd4aMNBNM9c4xW3kv6nQwy/RgZFHoxzHb84D05yPMAgULYRJ2eSpvjdnNK7lLsS
	FuFokqqWEqFjyTqRO6KT/vAH/7PCRD4B/LxJ3uoU/KIT0yjZz6631x3UTzBfpYdFG8fYxne2YkAk8
	yZ97aJjQ==;
Received: from mailer.gwdg.de ([134.76.10.26]:50293)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xewdt-007ZEJ-08;
	Sat, 19 Dec 2026 16:46:41 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xewds-000000002KO-49Ry;
	Sat, 19 Dec 2026 16:46:41 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sat, 19 Dec
 2026 16:46:40 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <shuah@kernel.org>,
	<linux-kselftest@vger.kernel.org>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH 0/2] KVM: nVMX: Missing VM-Entry checks for the HLT activity state
Date: Sat, 19 Dec 2026 16:46:20 +0100
Message-ID: <20261219154622.4082832-1-amirmohammad.eftekhar@cispa.de>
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
X-ClientProxiedBy: mbx19-fmz-01.um.gwdg.de (10.108.142.52) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

Hi,

The SDM has two checks on guest non-register state for the HLT activity
state that nested_check_guest_non_reg_state() doesn't do.  HLT requires
SS.DPL=0, and the only events that can be injected into HLT are external
interrupts, NMIs, #DB, #MC and the pending MTF VM-Exit.  KVM accepts
both entries, while hardware fails them as invalid guest state.  With an
injected event, KVM doesn't halt the vCPU at all and delivers the event
to an active L2.

This goes on top of my v3 "KVM: nVMX: Add the activity-state
cross-checks VM-entry requires", which adds the STI/MOV-SS and
wait-for-SIPI checks to the same function.  Patch 1 adds the HLT checks
after those.  Patch 2 is a selftest for both cases, plus a control that
enters HLT with an injected NMI, which has to keep working.

I tested on v7.3.9 on an i7-1355U.  Without patch 1 both entries are
accepted.  With v3 and patch 1 both fail with exit reason 0x80000021,
and the control still enters.  vmx_invalid_nested_guest_state,
state_test, vmx_preemption_timer_test, nested_exceptions_test and
smm_test pass, and the kvm-unit-tests vmx results are the same as
without the patches.

Thanks,
Amirmohammad

Amirmohammad Eftekhar (2):
  KVM: nVMX: Check SS.DPL and the injected event on nested VM-Entry into HLT
  KVM: selftests: Test nested VM-Entry checks on the HLT activity state

base-commit: 692aec42b44998269c8c70b6160b127308bc9114
prerequisite-patch-id: 95e800bebf9b6af28ac2c384cfb2f080467a2571
prerequisite-patch-id: f2d28e0795bef3dd852a0a3895e70f2ab30e8b56
