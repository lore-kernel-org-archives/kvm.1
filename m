Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696692;
	b=4p0wkSgyMrZxyT/+TjIbdeCz3gLOOxk0YJBcZ2UMkWmAMqwEzbbh7cO+Ao9K8ZdNoOdw
	 eEM6GmBJOQ++WVnz/1y7Cz6vEe5EtcoLUav8Et3QuO9fR2sGZWHDHiq7qr8VUV+JgsAff
	 qip+lN0Y93GLXb7Se0qR2Yh23iBAuuriIUyzVsinq329BTcYrNKcfAO/hFj9fvF6Qk3Ap
	 0/c/poCw27GjEOcH3zYmw5wW9BR2KvsQbqKlJRifwWHi3Zo8VJdVrMm8XZ5syIt915dE+
	 itYbpC7X0XWDdbyLPeyLGIR2jEOAvAHzZPU1UIAZRZa2W7xarPHSpzY5ksHKECafc3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696692;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=XFZ8thIlsEU6HlBhv9k+51Fd457xgFt346jK6bJogcQ=;
	b=RiUj6GuvC7EdMenYpl0vdT9dF1XCVIjw7KdbJ/EOoN5L+yeczbwnAGQ0b286jFn035Ox
	 xms+Zvdrk4UH5jGDuXBqg0GD2bqM42tUVm8bwO58pYelTwvCA8bd3jfVDmSiISYrcCDFk
	 B51U/DBnroA9qBiVG9fYjIYoclfN35qW/OD8Yx5JZqAOb4yyYpaQ67jI1hfVP5Cw1UKtZ
	 xdepnaPexM3IKdiOlR5bCd+FOQ/Kr/iitwRdyP/S+Pz0oPMCiDXp2EfqVhSiEgMjIUOEp
	 pfDNURVYKLDwBtPq1vXy3PppNbYxVy3IW2v4CxjCjCobijJmWzFaBsxqsfJtjadizhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=HZGzMNAj;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC99C606A32F;
	Sat, 19 Dec 2026 16:11:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC99C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=HZGzMNAj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:
	Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=XFZ8thIlsEU6HlBhv9k+51Fd457xgFt346jK6bJogcQ=; b=HZGzMNAjrHGuvbXOKu5DsmmpRs
	/UCPR8H46MF/1VcKPe35UC+HT/M4o1t9ZCOBkQgsA1OAIFCDVhQn+1DXR6zbYaSTdd3UVIhlUEAsJ
	H9dMyQIElp4xYDi06pLXRLl9e0xiYVDvmyGbHnfmZfnxsvKq4qm4QraxX3qE1IrEJuk9dJAAmjzz7
	sVv6TkR4XB/Khnf9aaRUImsRO7gBkCP2/3o4VSzHmLbh1AXt3hT6A8+OE+s7n0ng5jCqC3pX1so3c
	6etjvJtOV1XPZjOj8m6rDQC+H3DL/5teRvxIPtTDL6Ah+Wck67zvowjzZ8iv/usDlsDbTnu9vkh9e
	c0ZGDvNQ==;
Received: from mailer.gwdg.de ([134.76.10.26]:54157)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xex1o-007ZRh-1N;
	Sat, 19 Dec 2026 17:11:24 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xex1o-000000007ye-1WLc;
	Sat, 19 Dec 2026 17:11:24 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Sat, 19 Dec
 2026 17:11:18 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <tglx@kernel.org>, <bp@alien8.de>, <peterz@infradead.org>,
	<jpoimboe@kernel.org>
CC: <pawan.kumar.gupta@linux.intel.com>, <corbet@lwn.net>,
	<skhan@linuxfoundation.org>, <rdunlap@infradead.org>, <seanjc@google.com>,
	<pbonzini@redhat.com>, <linux-doc@vger.kernel.org>, <kvm@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <amirmohammad.eftekhar@cispa.de>,
	<amirmohammadeftekhar@gmail.com>
Subject: [PATCH] Documentation: l1tf: Describe the actual L2->L1 flush behaviour for nested VMX
Date: Sat, 19 Dec 2026 17:11:07 +0100
Message-ID: <20261219161107.4104942-1-amirmohammad.eftekhar@cispa.de>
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
X-ClientProxiedBy: MBX19-SUB-03.um.gwdg.de (10.108.142.68) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

Section 3.4 says that KVM flushes L1D "on every switch from the nested
virtual machine to the nested hypervisor".  KVM has never done that.
Only the emulated VMLAUNCH/VMRESUME requests a flush.  An emulated nested
VM-Exit goes through the same "cond" heuristics as any other VM-Exit.
Describe what the code actually does.

Whatever the nested VM-Exit pulls into L1D still isn't exposed to the
nested virtual machine, since every path back into it (nested_vmx_run(),
RSM via the emulator, KVM_SET_NESTED_STATE + vcpu_load) requests a flush.

Fixes: 5b76a3cff011 ("KVM: VMX: Tell the nested hypervisor to skip L1D flush on vmentry")
Signed-off-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
---
 Documentation/admin-guide/hw-vuln/l1tf.rst |   15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/Documentation/admin-guide/hw-vuln/l1tf.rst b/Documentation/admin-guide/hw-vuln/l1tf.rst
--- a/Documentation/admin-guide/hw-vuln/l1tf.rst
+++ b/Documentation/admin-guide/hw-vuln/l1tf.rst
@@ -563,10 +563,17 @@
    nested virtual machine, so that the nested hypervisor's secrets are not
    exposed to the nested virtual machine;
 
- - Flush the L1D cache on every switch from the nested virtual machine to
-   the nested hypervisor; this is a complex operation, and flushing the L1D
-   cache avoids that the bare metal hypervisor's secrets are exposed to the
-   nested virtual machine;
+ - Treat a switch from the nested virtual machine to the nested hypervisor
+   like any other VMEXIT handled by the bare metal hypervisor: with the
+   'always' L1D flush mode the L1D cache is flushed before the nested
+   hypervisor runs again; with the default 'cond' mode it is flushed only
+   if the switch went through one of the code paths that always request a
+   flush (e.g. the instruction emulator, an interrupt, or rescheduling of
+   the vCPU), so the bare metal hypervisor's address space layout may be
+   exposed to the nested hypervisor, as described for the 'cond' mode
+   above.  Data that the switch brings into the L1D cache is not exposed to
+   the nested virtual machine, because the next switch back to it flushes
+   the L1D cache;
 
  - Instruct the nested hypervisor to not perform any L1D cache flush. This
    is an optimization to avoid double L1D flushing.
